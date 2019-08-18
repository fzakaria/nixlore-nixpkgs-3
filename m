From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Sun, 18 Aug 2019 07:40:19 +0000
Message-ID: <65222.c522299218@nixpkgs.nixlore.dev>
In-Reply-To: <65222@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#issuecomment-522299218
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build mariadb-connector-c_2_3 mariadb-connector-c_3_1 mariadb-galera_25 unixODBCDrivers.mariadb
@GrahamcOfBorg test gitea mysql mysql-backup mysql-replication
