From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: change location configuration file to /etc/my.cnf
Date: Fri, 17 May 2019 22:10:20 +0000
Message-ID: <51314.c493613635@nixpkgs.nixlore.dev>
In-Reply-To: <51314@nixpkgs.nixlore.dev>
References: <51314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51314#issuecomment-493613635
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interresting - this seems to work indeed!

@Izorkin, can you explain why we should not pass /etc/my.cnf to `mysql_install_db`?
