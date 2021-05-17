From: "zenhack" <zenhack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Sandstorm.io
Date: Mon, 17 May 2021 00:54:43 +0000
Message-ID: <79204.c841910180@nixpkgs.nixlore.dev>
In-Reply-To: <79204@nixpkgs.nixlore.dev>
References: <79204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79204#issuecomment-841910180
X-GitHub-Login: zenhack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting aopom (2021-05-16 20:18:50)

>    It's strange, because I can get ekam to build on my NixOS host but
>    still can't in its nix sandbox with nix-build.

Yeah, I assume the nix sandbox is messing with the compiler's search
path somehow, but haven't pinned down the issue.

I updated the revision used in the WIP, but (unsurprisingly) same error.
