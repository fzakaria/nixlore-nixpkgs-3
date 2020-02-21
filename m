From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document OpenJDK bootstrapping process
Date: Fri, 21 Feb 2020 06:53:40 +0000
Message-ID: <11545.c589523928@nixpkgs.nixlore.dev>
In-Reply-To: <11545@nixpkgs.nixlore.dev>
References: <11545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11545#issuecomment-589523928
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a very old and stale Issue. The related files in nixpkgs have been modified and refactored a lot since this issue was created. I have had a quick look at the files in question ([bootstrap.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/openjdk/bootstrap.nix), [make-bootstrap.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/openjdk/make-bootstrap.nix)) and they look ok to me. Currently openjdk 7 is no longer available in unstable. Also I am unsure what kind of documentation @copumpkin is asking for here and what we are trying to fix with this issue.

So unless anybody objects I would vote to close this issue.

cc @Profpatsch , @shlevy
