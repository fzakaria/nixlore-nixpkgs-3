From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squirrel-sql: Add MSSQL driver.
Date: Tue, 09 Apr 2019 00:54:32 +0000
Message-ID: <55626.c481060347@nixpkgs.nixlore.dev>
In-Reply-To: <55626@nixpkgs.nixlore.dev>
References: <55626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55626#issuecomment-481060347
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cresh I've never used squirrel-sql before but I checkout out your branch, selected "Microsoft MSSQL Server JDBC Driver" and then tried to connect to a mssql database but got the following error:

> troy: JDBC Driver class not found
class java.lang.ClassNotFoundException: com.microsoft.sqlserver.jdbc.SQLServerDriver

Please advise.
