From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-boot: 2017.11 -> v2018.03-rc3
Date: Mon, 05 Mar 2018 17:55:07 +0000
Message-ID: <36340.c370505501@nixpkgs.nixlore.dev>
In-Reply-To: <36340@nixpkgs.nixlore.dev>
References: <36340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36340#issuecomment-370505501
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also wanted to document the patch I updated: It's based on dezgeg/u-boot@pythonp, but also accounts for u-boot/u-boot@15b97f5#diff-44b7a4b99d947fe1c4a313c4d890d8b6R384

Thanks for the fix, I will squash that in my U-Boot patch branch for 2018.03.

As the 2018.03 upstream release is only a week away, let's wait for that, then have https://github.com/NixOS/nixpkgs/pull/36232 adjusted for 2018.03, then finally the `ubootQemuAarch64` change.
