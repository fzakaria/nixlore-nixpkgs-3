From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.lib.inNixShell giving false positives
Date: Thu, 27 Aug 2015 01:08:45 +0000
Message-ID: <9438.c135227668@nixpkgs.nixlore.dev>
In-Reply-To: <9438@nixpkgs.nixlore.dev>
References: <9438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9438#issuecomment-135227668
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about introduce another variable (eg: `$EVAL_BY_NIX_SHELL`)
and `nix-shell` should unset it after launched.
