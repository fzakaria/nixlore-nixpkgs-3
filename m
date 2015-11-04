From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages without X dependencies
Date: Wed, 04 Nov 2015 08:01:16 +0000
Message-ID: <10811.c153626260@nixpkgs.nixlore.dev>
In-Reply-To: <10811@nixpkgs.nixlore.dev>
References: <10811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10811#issuecomment-153626260
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesnt work either:
- ((emacsWithPackages.override {emacs = emacs24-nox;}) (with (emacsPackagesGen emacs24-nox emacsPackages); [bbdb]))
