From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: change location configuration file to /etc/my.cnf
Date: Fri, 17 May 2019 11:13:57 +0000
Message-ID: <51314.c493417331@nixpkgs.nixlore.dev>
In-Reply-To: <51314@nixpkgs.nixlore.dev>
References: <51314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51314#issuecomment-493417331
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the looks of it this seems to have broken the `mysqlReplication` test:
https://hydra.nixos.org/build/85547230
