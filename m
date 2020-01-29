From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages: 4.19 -> 5.4
Date: Wed, 29 Jan 2020 00:34:57 +0000
Message-ID: <78713.c579539671@nixpkgs.nixlore.dev>
In-Reply-To: <78713@nixpkgs.nixlore.dev>
References: <78713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78713#issuecomment-579539671
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Something I wanted to write way before people chimed in about issues.)

Anyone's pet issue with the latest kernel is irrelevant to the question of changing the default, I believe. The previous LTS, 4.19, is still available. There will *always* be issues for a subset of users with different kernel versions.

Unless there were egregious regressions or bugs in the newer kernel, waiting until 20.09 is only punting the issue 6 months. There will not be a new LTS to move to in the next 6 months. 4.19 is slated for a December 2020 EOL.

Furthermore, sticking with an older release really hampers adoption on new devices, as new hardware is released, especially on laptops, it often becomes the case we need to point users towards the "new kernel" variant of the ISO.

Though, considering that intel iGPU issue, which I'm pretty sure I faced with 5.2 or 5.3 while test running it, it would be good to list this as an "errata" for the release, or something. It is bound to become a new common grievance.
