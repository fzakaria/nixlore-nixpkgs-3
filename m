From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl/tk: 8.6.6 -> 8.6.8 and create library symlink
Date: Sat, 13 Apr 2019 20:47:00 +0000
Message-ID: <35069.c482883693@nixpkgs.nixlore.dev>
In-Reply-To: <35069@nixpkgs.nixlore.dev>
References: <35069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35069#issuecomment-482883693
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package seems ready to be merged apart from the conflicting file?

EDIT: I see that there now already is a 64bit option available: https://github.com/nixos/nixpkgs/blob/969149302c3ad1a0fddcb19811ac674ebbbfe676/pkgs/development/interpreters/tcl/generic.nix#L29

This PR is not needed anymore, apart from the version bump. Should the version bump be based on staging or master?

Should this PR be closed?
