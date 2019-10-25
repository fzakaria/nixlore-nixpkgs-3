From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] mariadb-connector-c: reduce closure size
Date: Fri, 25 Oct 2019 07:21:41 +0000
Message-ID: <71860.c546235507@nixpkgs.nixlore.dev>
In-Reply-To: <71860@nixpkgs.nixlore.dev>
References: <71860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71860#issuecomment-546235507
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ln -sv mariadb $out/lib/mysql` and `ln -sv libmariadbclient.a $out/lib/mariadb/libmysqlclient.a`need to correct normal build others packages.
@GrahamcOfBorg test prosodyMysql
