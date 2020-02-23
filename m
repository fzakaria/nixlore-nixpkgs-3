From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add support for non-default bins
Date: Sun, 23 Feb 2020 10:09:49 +0000
Message-ID: <80869.c590052363@nixpkgs.nixlore.dev>
In-Reply-To: <80869@nixpkgs.nixlore.dev>
References: <80869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80869#issuecomment-590052363
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No objection to the addition but why aren't you just passing `--bins` to
cargo? That would get you all the binaries without having to specify any
names. Another related topic might be creating example executables (as
dedicated output?). Sometimes libraries provide example implementations
that are all one really needs.
