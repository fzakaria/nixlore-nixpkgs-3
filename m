From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Use fix and extend function for all-packages.nix
Date: Sun, 20 Mar 2016 21:38:27 +0000
Message-ID: <14000.c199033049@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000#issuecomment-199033049
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finished reviewing all the changes. Once we agree on the changes most of this should be squashed into bigger commits don't you think ?

Overall +1 for separating the all-packages in more logical chunks and making everything more flexible. I would like some more testing to make sure that cross-compilation, and `~/.nixpkgs/config.nix`. I also don't know what performance impact these changes are going to be. If that's the case then we should split the changes into two so that at least the first part can go in.
