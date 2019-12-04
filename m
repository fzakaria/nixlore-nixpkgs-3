From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Wed, 04 Dec 2019 16:00:34 +0000
Message-ID: <74091.c561709993@nixpkgs.nixlore.dev>
In-Reply-To: <74091@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#issuecomment-561709993
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer not sure I understand--are you suggesting I add `python.withPackages (ps: with ps; [mlflow])` to the derivation and then somehow set the PATH in subprocess? Wouldn't that be recursive? Also, currently I'm unable to set PATH in subprocess

Edit: didn't mean to sound like I have a preferred solution in the last comment. I'd simply be happy with `mlflow server` working without needing `nix-shell`
