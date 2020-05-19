From: "neumantm" <neumantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwallet complain about pinetry not installed when trying to open it
Date: Tue, 19 May 2020 15:54:53 +0000
Message-ID: <73332.c630913237@nixpkgs.nixlore.dev>
In-Reply-To: <73332@nixpkgs.nixlore.dev>
References: <73332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73332#issuecomment-630913237
X-GitHub-Login: neumantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this problem. I only have `sddm` and `plasma5` enabled and not `gnupg.agent`. I don't use home manager. KDE Wallet always just worked until I upgraded to `20-03` today.

I don't care what options need to be set in the background. But I'd expect enabling `plasma5` would automatically set them correctly, so that KdeWallet works out of the box.

EDIT: Just enabling `gnupg.agent` resolved it, but like I said I think KdeWallet should work out of the box. Especially as KDE is the desktop manager which is suggested to beginners in newly generated `configuration.nix`s.
