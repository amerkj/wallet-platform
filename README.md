# Wallet Platform

A digital wallet and payments platform, built one step at a time to learn fintech and Azure. Fake money only.

## Run it

You need Java 21 or newer and Docker Desktop running.

```powershell
$env:JAVA_HOME = 'C:\path\to\your\jdk'
```
```powershell
mvn spring-boot:run
```

This starts PostgreSQL and the app. Check it at http://localhost:8080/actuator/health. Stop it with Ctrl+C.

## Test it

```powershell
mvn verify
```

## Structure

| Path | What it is |
|---|---|
| `pom.xml` | Libraries and build |
| `.mvn/` | Makes Maven use only Maven Central for this project |
| `compose.yaml` | Local PostgreSQL |
| `src/main/java` | The application |
| `src/main/resources/application.yaml` | Settings |
| `src/main/resources/db/migration` | Database changes, in order. Never edit one that has already run; add a new one |
| `src/test/java` | Tests against a real PostgreSQL |

Each business area gets its own package under `com.walletplatform` when we reach it: `ledger`, `payments`, `risk`, `settlement`.
