From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: wrong hash for cypari2 patch
Date: Thu, 14 Feb 2019 19:56:33 +0000
Message-ID: <55780.c463770087@nixpkgs.nixlore.dev>
In-Reply-To: <55780@nixpkgs.nixlore.dev>
References: <55780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55780#issuecomment-463770087
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is surprising for multiple reasons

- I did specify the exact hash. Isn't `cgit`s `rawdiff` stable?
- Don't we mirror fixed-output derivations?

For reference (haven't looked into the differences yet), [here](https://gist.github.com/timokau/f4b3313b3c06bc67868e5f68b6c9f42f#file-cypari2-2-0-3-08l2b9w0rn1zrha6188j72f7737xs126gkgmydjd31baa6367np2-patch) is the old patch file from my nix store and [here](https://gist.github.com/timokau/f4b3313b3c06bc67868e5f68b6c9f42f#file-cypari2-2-0-3-08l2b9w0rn1zrha6188j72f7737xs126gkgmydjd31baa6367np2-patch) is the new one.
