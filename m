From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mssql-server: init at 15.0.4003.23-3
Date: Sun, 01 Mar 2020 01:50:39 +0000
Message-ID: <80609.c593029292@nixpkgs.nixlore.dev>
In-Reply-To: <80609@nixpkgs.nixlore.dev>
References: <80609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80609#issuecomment-593029292
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should probably create a `systemd` service running as a dedicated `mssql` user and see if you can get the program to limit mutable data to somewhere like `/var/lib/mssql`.

I wonder if @jonringer has any experience running `mssql` on linux and could provide any information... :thinking:
