From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option to automatically update the nix search cache
Date: Sun, 23 Sep 2018 19:31:11 +0000
Message-ID: <47225.c423841642@nixpkgs.nixlore.dev>
In-Reply-To: <47225@nixpkgs.nixlore.dev>
References: <47225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47225#issuecomment-423841642
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes definitely would be useful.

You really only need to update it when you run ```nix-channel --update```. I wonder if nix-channel could be made to run ```nix search -u``` automatically. Even better, just include the .json cache file in the channel tarball.
