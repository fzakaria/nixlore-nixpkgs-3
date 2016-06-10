From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2nix: 20160307 -> 0.1.0
Date: Fri, 10 Jun 2016 06:08:20 +0000
Message-ID: <16103.c225101311@nixpkgs.nixlore.dev>
In-Reply-To: <16103@nixpkgs.nixlore.dev>
References: <16103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16103#issuecomment-225101311
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use `nix-build -A go2nix.bin` but you're right it should produce all outputs by default https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix#L198
I'll try to find out how to fix it.
@zimbatm do you have any suggestions?
