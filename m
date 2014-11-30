From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos does not ensure bashInteractive is installed when the default shell isn't bash
Date: Sun, 30 Nov 2014 15:20:34 +0000
Message-ID: <4260.c64988407@nixpkgs.nixlore.dev>
In-Reply-To: <4260@nixpkgs.nixlore.dev>
References: <4260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4260#issuecomment-64988407
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yes, I don't see why `nix-shell` should by run by `bash` from the environment; specifying an absolute-path shebang would solve this. But maybe someone knows a reason why it's better the current way.
