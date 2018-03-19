From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: fix /bin/sh impurity in ./configure
Date: Mon, 19 Mar 2018 21:59:34 +0000
Message-ID: <37383.c374396146@nixpkgs.nixlore.dev>
In-Reply-To: <37383@nixpkgs.nixlore.dev>
References: <37383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37383#issuecomment-374396146
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is fine under Nix 2.0. It's just that the 52.205.244.63 builder (listed here: https://hydra.nixos.org/build/71326198) needs Nix 2.0 instead of some really obsolete unstable Nix release.
