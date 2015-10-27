From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS] Xfce and i3 combination broken
Date: Tue, 27 Oct 2015 09:28:57 +0000
Message-ID: <10634.c151428430@nixpkgs.nixlore.dev>
In-Reply-To: <10634@nixpkgs.nixlore.dev>
References: <10634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10634#issuecomment-151428430
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, as I just use `desktopManager.xfce.enable = true;` and auto-start WM from my xfce session (XMonad). I'm not even certain `windowManager` is a good way to configure such things, as it seems very user-specific to me.
