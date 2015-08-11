From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Emacs now can access all NixOS info files
Date: Tue, 11 Aug 2015 07:30:33 +0000
Message-ID: <8519.c129739662@nixpkgs.nixlore.dev>
In-Reply-To: <8519@nixpkgs.nixlore.dev>
References: <8519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8519#issuecomment-129739662
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: Do you see reasons against integrating your setup to be sourced
via /etc/profile, e.g. in the generated /nix/store/...-set-environment,
where also ASPELL_CONF is handled to include the various profiles.

## 

Florian Friesdorf flo@chaoflow.net
GPG FPR: 7A13 5EEE 1421 9FC2 108D  BAAF 38F8 99A3 0C45 F083
