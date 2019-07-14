From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce `foreach`, `combined` and `combined map` idioms
Date: Sun, 14 Jul 2019 10:59:48 +0000
Message-ID: <57091.c511192953@nixpkgs.nixlore.dev>
In-Reply-To: <57091@nixpkgs.nixlore.dev>
References: <57091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57091#issuecomment-511192953
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse done https://github.com/NixOS/nixpkgs/pull/64723. I've removed varargs behavior to keep it simple.

Overall, I still love my `combined` and `combined map` approach, even if it sounds complicated. So ruby. Maybe also embed https://github.com/NixOS/nixpkgs/pull/57584 into `combined map`

And while we are here, the support from Nix for python-styled generators would also be great. https://github.com/NixOS/nix/issues/2543
