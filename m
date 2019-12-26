From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regressions due to patchelf: 0.9 -> 0.10
Date: Thu, 26 Dec 2019 18:24:27 +0000
Message-ID: <69213.c569108710@nixpkgs.nixlore.dev>
In-Reply-To: <69213@nixpkgs.nixlore.dev>
References: <69213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69213#issuecomment-569108710
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd really prefer if `patchelf` from nixpkgs could point to the the latest official release. If `vscode` and `vscodium` don't work with the latest patchelf, we could keep a `patchelf_0_9` attribute until the bugs are fixed in patchelf.

Are we able to reproduce the udev error with a NixOS VM test, or is it a Xen-specific thing?
