From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Passopolis password manager service
Date: Tue, 23 May 2017 20:47:29 +0000
Message-ID: <25907.c303527251@nixpkgs.nixlore.dev>
In-Reply-To: <25907@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907#issuecomment-303527251
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still requires a database password with the default settings:

```
org.postgresql.util.PSQLException: The server requested password-based authentication, but no password was provided.
```

This has to be provided in the database url: https://jdbc.postgresql.org/documentation/80/connect.html
