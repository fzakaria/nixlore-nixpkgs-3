From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d -> No space left on device
Date: Sat, 23 Jan 2016 01:28:55 +0000
Message-ID: <12559.c174103940@nixpkgs.nixlore.dev>
In-Reply-To: <12559@nixpkgs.nixlore.dev>
References: <12559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12559#issuecomment-174103940
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, desktop users should have a big hard drive and servers should have monitoring.

i have a 20 GB test vm completely full with nix store, generations and nox-review builds... and about 200MB test files.
the problem here is that i can't clean up the NixOS system if `nix-collect-garbage` don't work anymore.
in that case it would be good if it can delete things without needing to write anything.
