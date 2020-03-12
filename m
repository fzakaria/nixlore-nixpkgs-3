From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 12.8.5 -> 12.8.6
Date: Thu, 12 Mar 2020 09:13:09 +0000
Message-ID: <82374.c598082474@nixpkgs.nixlore.dev>
In-Reply-To: <82374@nixpkgs.nixlore.dev>
References: <82374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82374#issuecomment-598082474
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried it yet, but it looks good. One thing I've noticed, however, is how the `ugorji/go` dep keeps flipping between `v1.1.4` and `d75b2dcb6bc8` every time we update, so I tried running the update script multiple times and it does indeed just flip back and forth between them even on the same version of gitaly. No idea why this happens, but maybe we should settle for the `v1.1.4` version, since it's more recent and actually tagged? :)
