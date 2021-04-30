From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [steam] Steam Remote Play Together no longer works; libtier0_s.so missing
Date: Fri, 30 Apr 2021 15:42:10 +0000
Message-ID: <86257.c830183951@nixpkgs.nixlore.dev>
In-Reply-To: <86257@nixpkgs.nixlore.dev>
References: <86257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86257#issuecomment-830183951
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also set ` SYSTEM_LD_LIBRARY_PATH` to `LD_LIBRARY_PATH`, as some zachtronics games did the scrubbing as well.

https://github.com/NixOS/nixpkgs/blob/c8dff328e51f62760bf646bc345e3aabcfd82046/pkgs/games/steam/fhsenv.nix#L55
