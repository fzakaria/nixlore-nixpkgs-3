From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: 10.2.16 -> 10.2.17
Date: Tue, 28 Aug 2018 15:31:31 +0000
Message-ID: <45199.c416631985@nixpkgs.nixlore.dev>
In-Reply-To: <45199@nixpkgs.nixlore.dev>
References: <45199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45199#issuecomment-416631985
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir these "2" tests are the same since `mysql` is an alias for `mariadb`. If you really want mysql, use `pkgs.mysql57`.
