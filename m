From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] glibc: 2.30 -> 2.31
Date: Mon, 29 Jun 2020 12:26:38 +0000
Message-ID: <79391.c651084592@nixpkgs.nixlore.dev>
In-Reply-To: <79391@nixpkgs.nixlore.dev>
References: <79391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79391#issuecomment-651084592
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra's "practical speed" on `aarch64` seems relatively low lately and `aarch64` hopefully isn't in that much risk of difference from `x86_64`.  Perhaps we can merge this into `staging` a bit "faster"? (What do you think?)

I tried to build stdenv and a couple packages on the community machine (current commit 4e826ead).  Does some package seem very risky?  (Of course we can fix even larger problems later, directly on `staging`, but you know.)
