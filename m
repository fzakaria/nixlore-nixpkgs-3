From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 13 Feb 2018 00:50:04 +0000
Message-ID: <34645.c365113990@nixpkgs.nixlore.dev>
In-Reply-To: <34645@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#issuecomment-365113990
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* systemd update changed expression significantly, will resolve soon
* am seeing stdenv retaining references it shouldn't, investigating now/first

EEP more investigation required but it appears "xz" currently contains reference to bootstrap tools on master (for glibc), at least when built with Nix 2.0 (although not sure if it's limited to that)!

Will create issue for this...
