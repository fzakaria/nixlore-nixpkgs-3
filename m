From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Wed, 13 Mar 2019 14:13:50 +0000
Message-ID: <57123.c472438724@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-472438724
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> haskellPackageOverrides
> See the new patch. I made your [ee1f34e](https://github.com/NixOS/nixpkgs/commit/ee1f34e9f1d89735d3ed78f8429d8435b807a247) not as violent with the HEAD of this branch. Does that look ok?

No, please don't re-introduce that option. I'm glad it is gone.

I also notice there's an `rPackageOverrides` now which I don't want either (or did I misread the patch?).
