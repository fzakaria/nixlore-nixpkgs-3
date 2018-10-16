From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb.connector-c: 2.3.6 -> 2.3.7
Date: Tue, 16 Oct 2018 06:32:57 +0000
Message-ID: <48078.c430117541@nixpkgs.nixlore.dev>
In-Reply-To: <48078@nixpkgs.nixlore.dev>
References: <48078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48078#issuecomment-430117541
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `staging` is correct, that's where mass-rebuild PRs usually go to. (`staging-next` is to fix/stabilize a snapshot of `staging` before merging to `master`. `staging-18.09` is for mass-rebuild changes to 18.09).

@GrahamcOfBorg build mariadb.connector-c unixODBCDrivers.mariadb
