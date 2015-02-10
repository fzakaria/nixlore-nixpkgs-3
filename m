From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default applications for xserver specified by mime types
Date: Tue, 10 Feb 2015 23:05:05 +0000
Message-ID: <5966.c73803676@nixpkgs.nixlore.dev>
In-Reply-To: <5966@nixpkgs.nixlore.dev>
References: <5966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5966#issuecomment-73803676
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add option `noDisplay` to `make-desktopitem/default.nix` and make all generated desktop files to `NoDisplay=true` so they do not appear in menus
- add only one file per multiple mimetypes
- a bit of refactoring
- rebased to master

PS: Has anyone already tried this feature on their setup?
