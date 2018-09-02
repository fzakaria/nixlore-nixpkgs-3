From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications are missing icons in gnome-shell activity and dock (not reproducible in a fresh account)
Date: Sun, 02 Sep 2018 13:07:25 +0000
Message-ID: <45935.c417929690@nixpkgs.nixlore.dev>
In-Reply-To: <45935@nixpkgs.nixlore.dev>
References: <45935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45935#issuecomment-417929690
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `nix-env -iA nixos.gtk3` on one of the two machines, it did not help.

Note that Firefox also had this issue, but then it was fixed, apparently in this commit: 6ca5577699da47e8b9eabd7218be53d651bf543d.
