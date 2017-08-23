From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uutils/coreutils
Date: Wed, 23 Aug 2017 20:50:50 +0000
Message-ID: <28114.c324458533@nixpkgs.nixlore.dev>
In-Reply-To: <28114@nixpkgs.nixlore.dev>
References: <28114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28114#issuecomment-324458533
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw do we want to add an option which allows to change the coreutils pkg from `coreutils` to `uutils-coreutils`?
Something like `environment.coreUtils = pkgs.coreutils;` and every module should start start using `cfg.environment.coreUtils`.
