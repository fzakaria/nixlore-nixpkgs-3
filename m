From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Thu, 30 May 2019 16:13:48 +0000
Message-ID: <29661.c497387585@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-497387585
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding glibc issue, you might need to set a similar option to what is used in ROOT:
https://github.com/NixOS/nixpkgs/blob/2c074fc6c8d278a8e8e7c3bfec42b7e762199fb4/pkgs/applications/science/misc/root/default.nix#L63

From my experience with ROOT and nixpkgs I can say that you probably do *not* want to use the cc wrapper.
