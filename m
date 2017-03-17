From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper: 0.8.3 -> 1.3.1
Date: Fri, 17 Mar 2017 17:14:51 +0000
Message-ID: <23969.c287415976@nixpkgs.nixlore.dev>
In-Reply-To: <23969@nixpkgs.nixlore.dev>
References: <23969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23969#issuecomment-287415976
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to make a source build, but without success. I looked to [nix-tour](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/applications/misc/nix-tour/default.nix) as an example of an electron application, and also found the [yarn2nix](https://github.com/moretea/yarn2nix), which maybe helps with the build. Unfortunately I wasn't able to do a successful build, and chose the easy way of using the package for the update. If I have some time, I'll try again, but any guidance on how to build an electron app is appreciated.
