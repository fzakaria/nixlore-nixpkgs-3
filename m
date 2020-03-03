From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mssql-server: init at 15.0.4003.23-3
Date: Tue, 03 Mar 2020 22:31:09 +0000
Message-ID: <80609.c594205046@nixpkgs.nixlore.dev>
In-Reply-To: <80609@nixpkgs.nixlore.dev>
References: <80609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80609#issuecomment-594205046
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could I get some clarification on what you mean by separate mutable state from binaries? Is the problem that `/var/opt/mssql/` is not where programs should be storing mutable state, and you want this wrapped up in a `systemd` service that configures `mssql-server` to store it in a more idiomatic place?
