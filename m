From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.msodbcsql17: 17.2.0.1 -> 17.4.1.1
Date: Mon, 21 Oct 2019 15:22:36 +0000
Message-ID: <67594.c544565851@nixpkgs.nixlore.dev>
In-Reply-To: <67594@nixpkgs.nixlore.dev>
References: <67594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67594#issuecomment-544565851
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spencerjanssen I recently updated to `19.09` and suddenly this is no longer working for me. Error is
```
[08001][Microsoft][ODBC Driver 17 for SQL Server]SSL Provider: [OpenSSL library could not be loaded, make sure OpenSSL 1.0 or 1.1 is installed]
[08001][Microsoft][ODBC Driver 17 for SQL Server]Client unable to establish connection
```

I'm confused because I specifically tested this and it had worked... :thinking: Is everything working on your setup on `19.09`?
