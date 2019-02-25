From: "EvilFreelancer" <EvilFreelancer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot mix incompatbile Qt library after commit af6b20c (release 18.09)
Date: Mon, 25 Feb 2019 13:28:41 +0000
Message-ID: <55994.c467010862@nixpkgs.nixlore.dev>
In-Reply-To: <55994@nixpkgs.nixlore.dev>
References: <55994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55994#issuecomment-467010862
X-GitHub-Login: EvilFreelancer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After running `nix-env -u --eq` the problem was gone.

This is not helped to me, because I don't have applications installed to user namespace.
And some application installed to root depends on old Qt, and whole KDE is not want to work by this reason.
Maybe you know how to detect the application, which depends on old Qt? (for removing from my system of course)
