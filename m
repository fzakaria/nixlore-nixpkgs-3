From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_7_4.nvidiaPackages.legacy_580.mod
Date: Sat, 26 Dec 2026 19:31:44 +0000
Message-ID: <607411.c8101454960@nixpkgs.nixlore.dev>
In-Reply-To: <607411@nixpkgs.nixlore.dev>
References: <607411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607411#issuecomment-8101454960
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226193144.DWVS-JY06s1AqQQMFHtf3Bld_z15fMUGSQgQGNBw2Cw@z>

The cachyOS patch corresponds to this commit: https://github.com/NVIDIA/open-gpu-kernel-modules/commit/eeb7ac9945eecec32e048773bdad4763c22b71ad, the branch contains numerous other fixes that can't be applied to the closed source driver.

I might need to selectively apply this patch for the closed driver, while overriding the open driver to use the actual full branch.
