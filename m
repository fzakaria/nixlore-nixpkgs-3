From: "thespacepanda" <thespacepanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using zsh as your default shell makes nix-shell have a strange prompt
Date: Tue, 23 Sep 2014 22:14:44 +0000
Message-ID: <4178.c56598650@nixpkgs.nixlore.dev>
In-Reply-To: <4178@nixpkgs.nixlore.dev>
References: <4178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4178#issuecomment-56598650
X-GitHub-Login: thespacepanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated it, but I figured that being in the title would have been enough. Since this is an issue, but I have found the fix (making sure bashInteractive is installed on your system) should this be reopened and moved somewhere appropriate? I think that with bash as your default shell, nixos makes sure you have bashInteractive installed (since you will definitely be using it interactively), but with zsh as your default shell, it only thinks it needs bash. So maybe it is a dependency issue for nix-shell? Or something about the way nixos handles default shells?
