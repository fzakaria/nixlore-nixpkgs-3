From: "bstrik" <bstrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockapps for windowmaker
Date: Wed, 18 Feb 2015 21:24:14 +0000
Message-ID: <6443.c74950849@nixpkgs.nixlore.dev>
In-Reply-To: <6443@nixpkgs.nixlore.dev>
References: <6443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6443#issuecomment-74950849
X-GitHub-Login: bstrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backslash is needed here otherwise I get an "undefined variable sourceRoot".
I took this from existing packages in the nixpkgs repository.
If there is a better way please let me know. 
This is mentioned in the [Nix manual](http://nixos.org/nix/manual/#ssec-values)
