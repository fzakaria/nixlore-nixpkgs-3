From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: graalvm 19.2.1 -> 20.0.0 (plus some refactoring)
Date: Wed, 03 Feb 2021 13:45:24 +0000
Message-ID: <86244.c772516735@nixpkgs.nixlore.dev>
In-Reply-To: <86244@nixpkgs.nixlore.dev>
References: <86244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86244#issuecomment-772516735
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

good points here. I'm keeping the branch. There was a problem with the embedded llvm compiler in the prebuilt sources. If that isn't resolved in the near future, I will continue this work. I'm still waiting for the java PR to be merged https://github.com/NixOS/nixpkgs/pull/85902 (I see now that it needs rebase), but without the static java, building graalvm from sources wont work. Must admit that in the end, it was bit demotivating that it took so much time for reviews and I had put a lot of hours in this (which is why I'm bit burnt from the graalvm from sources and happy to see the prebuilts working mostly).
