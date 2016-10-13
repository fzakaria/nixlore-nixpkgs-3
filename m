From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make virtualenv use pythonFull, not python
Date: Thu, 13 Oct 2016 08:43:09 +0000
Message-ID: <7134.c253451653@nixpkgs.nixlore.dev>
In-Reply-To: <7134@nixpkgs.nixlore.dev>
References: <7134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7134#issuecomment-253451653
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #19309 we don't have separate modules anymore except tkinter, which is like a 'normal' Python package: pythonPackages.tkinter.

I will soon write some docs on how `virtualenv` can be used with Nix and what to be wary of.
