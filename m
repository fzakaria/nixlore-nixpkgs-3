From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: change location configuration file to /etc/my.cnf
Date: Sun, 02 Dec 2018 19:30:47 +0000
Message-ID: <51314.c443534967@nixpkgs.nixlore.dev>
In-Reply-To: <51314@nixpkgs.nixlore.dev>
References: <51314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51314#issuecomment-443534967
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is more convenient to view/edit my.cnf in default and static location.
mysql, mysql_install_db, mariabackup are looking by default for my.cnf in /etc. After this change, one does not need to always specify --defaults-extra-file, to point the utilities to non-default location of my.cnf.
