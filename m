From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-msgpack test fails when building on my machine due to encoding
Date: Sun, 11 Nov 2018 13:26:53 +0000
Message-ID: <50231.c437670138@nixpkgs.nixlore.dev>
In-Reply-To: <50231@nixpkgs.nixlore.dev>
References: <50231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50231#issuecomment-437670138
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps relevant, another python package has this:

https://github.com/NixOS/nixpkgs/blob/54539972c4a8832765e75440e16d3475c145bef9/pkgs/applications/misc/buku/default.nix#L30-L32

Added [here](https://github.com/NixOS/nixpkgs/commit/fb62250664fef3c1a51a942a5b7c2fd97070166d#diff-4f933ad48d19b3afa83aeb914e9a2379R29) with comment "[Another issue was due to locale issues](https://github.com/NixOS/nixpkgs/pull/26968#issue-128166335)".

@Infinisil Do you remember if this was necessary only on your machine, or also for Hydra?
