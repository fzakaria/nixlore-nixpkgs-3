From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mssql-server: init at 15.0.4003.23-3
Date: Sat, 29 Feb 2020 16:25:17 +0000
Message-ID: <80609.c592962374@nixpkgs.nixlore.dev>
In-Reply-To: <80609@nixpkgs.nixlore.dev>
References: <80609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80609#issuecomment-592962374
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.microsoft.com/en-us/sql/linux/sql-server-linux-faq?view=sql-server-ver15
> All files in the /var/opt/mssql file folder should be owned by the mssql user and belong to the mssql group. Both the mssql user and group should have read-write permissions of all files and directories.

@xavierzwirtz how does this work with the `/nix/store`?
