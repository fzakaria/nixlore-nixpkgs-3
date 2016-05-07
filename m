From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] emacs-packages: various updates
Date: Sat, 07 May 2016 22:22:21 +0000
Message-ID: <15295.c217672420@nixpkgs.nixlore.dev>
In-Reply-To: <15295@nixpkgs.nixlore.dev>
References: <15295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15295#issuecomment-217672420
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides the line notes, the only thing I would ask is that you rename the mass package update commits following the convention described [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix#L12). That will make it easier to tell at a glance when the package sets were last updated. (It's easy to tell from `git log`, but the GitHub interface is a little obtuse.)
