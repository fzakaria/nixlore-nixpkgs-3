From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mirroring is bad
Date: Thu, 24 Sep 2015 08:01:44 +0000
Message-ID: <10026.c142846088@nixpkgs.nixlore.dev>
In-Reply-To: <10026@nixpkgs.nixlore.dev>
References: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-142846088
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> probably an option like "max. number of parallel requests per host" would be useful

Maybe, but not all hosts behave the same, e.g. for cache.nixos.org we do want to utilize many more parallel requests. (At least for checking whether paths are in the cache, though there is a separate setting for that already, `binary-caches-parallel-connections = 150`.)
