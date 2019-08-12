From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It's not clear to me how to update go packages made with go2nix
Date: Mon, 12 Aug 2019 11:57:09 +0000
Message-ID: <23416.c520395283@nixpkgs.nixlore.dev>
In-Reply-To: <23416@nixpkgs.nixlore.dev>
References: <23416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23416#issuecomment-520395283
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent version of etcd is [using go modules](https://github.com/etcd-io/etcd/commit/527ff8216d0ab5e0a8e9604d0d9f6b226af3d510#diff-37aff102a57d3d7b797f152915a6dc16).
You can try to use [buildGoModule](https://nixos.org/nixpkgs/manual/#ssec-go-modules) or alternatively fallback to https://github.com/adisbladis/vgo2nix
