From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8812au: 5.2.20.2_28373.20180619 -> 5.2.20.2_28373.20190903
Date: Tue, 10 Sep 2019 14:45:01 +0000
Message-ID: <68419.c529969886@nixpkgs.nixlore.dev>
In-Reply-To: <68419@nixpkgs.nixlore.dev>
References: <68419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68419#issuecomment-529969886
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien The version currently set to the one indicated in https://github.com/zebulon2/rtl8812au-driver-5.2.20/blob/master/Realtek_Changelog.txt

This repo just contains a bunch of fixes on top of the realtek source code. Do you have a suggestion for what you'd prefer the `version` to be? I could append the current date, but the version string is already very long-- even more so when you consider the derivation `linuxPackages.rtl8812au` prepends the kernel version as well.
