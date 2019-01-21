From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibmm: fix darwin build
Date: Mon, 21 Jan 2019 16:38:08 +0000
Message-ID: <54428.c456133818@nixpkgs.nixlore.dev>
In-Reply-To: <54428@nixpkgs.nixlore.dev>
References: <54428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54428#issuecomment-456133818
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a few more failures ([the full list of](https://hydra.nixos.org/eval/1501286?filter=x86_64-darwin&compare=1501262&full=#tabs-now-fail)):

- [`gtk2-x11`](https://hydra.nixos.org/build/87683679) and it's gtk3 variant, not sure if these make sense on darwin?
- [`libfm`](https://hydra.nixos.org/build/87684553)
