From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Wed, 01 Aug 2018 14:44:18 +0000
Message-ID: <43833.c409600172@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-409600172
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I was able to build a few derivations based on this patch overnight (inkscape, bat, icoutils). Things seem to be working.

One last question: Is ```patchShebangsAuto``` an okay name for the auto patchshebangs hook? I was also thinking something like ```patchShebangsHook```, etc.
