From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot switch to latest unstable
Date: Tue, 08 Sep 2015 09:54:42 +0000
Message-ID: <9719.c138499854@nixpkgs.nixlore.dev>
In-Reply-To: <9719@nixpkgs.nixlore.dev>
References: <9719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9719#issuecomment-138499854
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the problem: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/channel.nix#L20

@edolstra shouldn't this code be updated w.r.t the new channel layout?

To reproduce put `<nixos/modules/installer/cd-dvd/channel.nix>` in the imports, I had that because of a weird installation I did on this VM. Not sure if this is still correct to have.
