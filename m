From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty won't start - found no glX extensions
Date: Sun, 23 Feb 2020 09:03:27 +0000
Message-ID: <80702.c590047338@nixpkgs.nixlore.dev>
In-Reply-To: <80702@nixpkgs.nixlore.dev>
References: <80702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80702#issuecomment-590047338
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that `nix-env -u ... --always` fixes the problem. 

There is a thread on discourse that explains the reasons behind this kind of problems with libGL:
https://discourse.nixos.org/t/libgl-undefined-symbol-glxgl-core-functions/512/6

I'll close this issue as there is apparently no solution.
