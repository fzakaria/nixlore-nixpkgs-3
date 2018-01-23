From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Tue, 23 Jan 2018 11:01:27 +0000
Message-ID: <31263.c359755794@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-359755794
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See discussion above (https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-343573615 in particular) on why `/usr/lib` would not help. 

> As a bonus, you could then support running executables compiled for other distros on NixOS.

We already can do that.
