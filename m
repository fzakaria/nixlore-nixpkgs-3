From: "mdehollander" <mdehollander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env uses a ton of memory
Date: Sat, 26 Aug 2023 19:32:49 +0000
Message-ID: <38635.c1694487542@nixpkgs.nixlore.dev>
In-Reply-To: <38635@nixpkgs.nixlore.dev>
References: <38635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-1694487542
X-GitHub-Login: mdehollander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been also running into this memory issue on a opensuse tumbleweed machine with nix installed. Installing packages worked using the `-iA` flag, but how to update them? 
Running `nix-channel --update` and `nix-env --upgrade` has the same memory problems. And there is no `nixos-rebuild` or `home-manager` available, as those are the other suggested upgrade options.
