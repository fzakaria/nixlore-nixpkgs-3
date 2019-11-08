From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman: 1.6.2 -> 1.6.3
Date: Fri, 08 Nov 2019 09:21:58 +0000
Message-ID: <73016.c551451680@nixpkgs.nixlore.dev>
In-Reply-To: <73016@nixpkgs.nixlore.dev>
References: <73016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73016#issuecomment-551451680
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   do you mind changing the outputs of podman to:
>
> outputs = [ "out" "man" ];

That breaks the build (also after changing $bin to $out). I'll take a look at that later.
