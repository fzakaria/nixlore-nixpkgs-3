From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Enable new dtags in a way that works with binutils 2.30.
Date: Thu, 19 Jul 2018 02:32:58 +0000
Message-ID: <43531.c406135297@nixpkgs.nixlore.dev>
In-Reply-To: <43531@nixpkgs.nixlore.dev>
References: <43531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43531#issuecomment-406135297
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you `readelf -d` the resulting `hello-test` binary, does it show RPATH or RUNPATH?  And what path does it contain?
