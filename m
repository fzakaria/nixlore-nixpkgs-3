From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-c: fix socket path
Date: Wed, 09 Oct 2019 12:01:13 +0000
Message-ID: <70010.c539969861@nixpkgs.nixlore.dev>
In-Reply-To: <70010@nixpkgs.nixlore.dev>
References: <70010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70010#issuecomment-539969861
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In source not found MYSQL_UNIX_ADDR. 
Used only MARIADB_UNIX_ADDR
https://github.com/MariaDB/mariadb-connector-c/blob/c6403c4c847d94ed6b40d3fd128e729271867e75/CMakeLists.txt#L189-L191
