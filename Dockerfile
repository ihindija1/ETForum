FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY ETForum/ETForum.csproj ETForum/
RUN dotnet restore ETForum/ETForum.csproj
COPY ETForum/ ETForum/
RUN dotnet publish ETForum/ETForum.csproj -c Release --no-restore -o /publish

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /publish .
RUN mkdir -p wwwroot/uploads/profile && chown -R "$APP_UID" wwwroot/uploads
ENV ASPNETCORE_HTTP_PORTS=8080
ENV PortfolioDemo__Enabled=true
EXPOSE 8080
USER $APP_UID
ENTRYPOINT ["dotnet", "ETForum.dll"]
