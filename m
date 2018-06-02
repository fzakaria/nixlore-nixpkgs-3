From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 40 (release-18.03)
Date: Sat, 02 Jun 2018 20:35:09 +0000
Message-ID: <39366.c394115346@nixpkgs.nixlore.dev>
In-Reply-To: <39366@nixpkgs.nixlore.dev>
References: <39366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39366#issuecomment-394115346
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the source of [exiv2](https://github.com/NixOS/nixpkgs/blob/release-18.03/pkgs/development/libraries/exiv2/default.nix) it seems that [this patch](https://github.com/Exiv2/exiv2/pull/120) is included. It fixes some of the CVE's:

CVE-2017-11337
CVE-2017-11338
CVE-2017-11339
CVE-2017-11340
CVE-2017-11553
CVE-2017-11591
CVE-2017-11592
CVE-2017-11683
CVE-2017-12955
CVE-2017-12956
CVE-2017-12957
