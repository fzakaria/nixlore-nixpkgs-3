From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild always downloads nix expressions when doing --upgrade
Date: Sat, 28 May 2016 12:26:12 +0000
Message-ID: <15755.c222305998@nixpkgs.nixlore.dev>
In-Reply-To: <15755@nixpkgs.nixlore.dev>
References: <15755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15755#issuecomment-222305998
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still ;-) not a problem, but i'm a little bit curious...
Would you please tell me?
I tried this —
for i in {1..10}; do nixos-rebuild dry-build --upgrade; done
Every time it downloaded nixexprs's (with the same nixos-16.03.885.15e7e6e version).
Is it normal?
