From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS] Xfce and i3 combination broken
Date: Tue, 27 Oct 2015 09:44:08 +0000
Message-ID: <10634.c151435488@nixpkgs.nixlore.dev>
In-Reply-To: <10634@nixpkgs.nixlore.dev>
References: <10634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10634#issuecomment-151435488
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note: multi-user systems aren't very common nowadays, but still, it feels wrong to me (personally) to set such things in `configuration.nix`. Maybe we should allow them (also) in `~/.nixpkgs/config.nix` or a similar location (in future), even custom `desktopManager`, etc. (Not very constructive for this issue; I'm sorry.)
