From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hash-slinger: init at 2.7.0
Date: Sun, 31 Jul 2016 09:02:43 +0000
Message-ID: <17323.c236419264@nixpkgs.nixlore.dev>
In-Reply-To: <17323@nixpkgs.nixlore.dev>
References: <17323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17323#issuecomment-236419264
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`py-unbound` seems to be an extension module; it is a package used as a library. In that case it needs to go via `python-packages.nix`.

edit: oops, just saw it actually is there :-)
