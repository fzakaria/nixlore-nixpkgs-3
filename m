From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb-client depends on gcc at runtime
Date: Sat, 08 Oct 2016 00:56:08 +0000
Message-ID: <19338.c252391892@nixpkgs.nixlore.dev>
In-Reply-To: <19338@nixpkgs.nixlore.dev>
References: <19338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19338#issuecomment-252391892
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is "mysqlbug" the only thing referencing gcc? It was removed in mariadb 10.2, I think.
