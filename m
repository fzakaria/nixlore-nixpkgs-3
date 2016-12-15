From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.libunwind: fix install phase
Date: Thu, 15 Dec 2016 03:51:57 +0000
Message-ID: <21003.c267231895@nixpkgs.nixlore.dev>
In-Reply-To: <21003@nixpkgs.nixlore.dev>
References: <21003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21003#issuecomment-267231895
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok! It looks like the bad hash is from the Linux version of libunwind:

https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/development/libraries/libunwind/default.nix#L8
