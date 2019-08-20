From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS don't use CPUs full potential
Date: Tue, 20 Aug 2019 23:50:55 +0000
Message-ID: <67113.c523238815@nixpkgs.nixlore.dev>
In-Reply-To: <67113@nixpkgs.nixlore.dev>
References: <67113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67113#issuecomment-523238815
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, i seem to be in the same boat as well, (although my max is 4.2Ghz, so less of a loss).

`$ watch -n.1 "cat /proc/cpuinfo | grep \"^[c]pu MHz\""` shows me at only 3.99-4Ghz

Although, I'm okay with that since my temps are around ~80C. Those large `nix-review`s really get every ounce out of the silicon :)
