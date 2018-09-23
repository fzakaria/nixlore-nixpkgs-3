From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to load postgreSQL plugins without service module
Date: Sun, 23 Sep 2018 02:58:12 +0000
Message-ID: <47200.c423788098@nixpkgs.nixlore.dev>
In-Reply-To: <47200@nixpkgs.nixlore.dev>
References: <47200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47200#issuecomment-423788098
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems i can build a postgresqlAnPlugins package, then copy postgres package and extension into it?
how can i implement in stdenv.mkDerivation? can someone offer me an example?
