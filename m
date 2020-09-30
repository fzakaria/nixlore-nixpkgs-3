From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Wed, 30 Sep 2020 16:47:43 +0000
Message-ID: <35464.c701511511@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-701511511
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I'm using nixos.  What do you mean by configuration?  I use xmonad and I don't have gnome, if that's what you mean.  I haven't set `programs.gnupg.agent.enable = true` in my configuration.nix.  I installed gpg, pinentry, pinentry-curses, and gnupg1 by putting them in my environment.systemPackages.  I'm on nixos-20.03.  I wasn't aware that gpg required a gpg-agent so I didn't look that up in the nixos options.
