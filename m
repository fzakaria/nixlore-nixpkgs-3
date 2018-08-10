From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: update url to patch file
Date: Fri, 10 Aug 2018 07:42:22 +0000
Message-ID: <44815.c412003186@nixpkgs.nixlore.dev>
In-Reply-To: <44815@nixpkgs.nixlore.dev>
References: <44815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44815#issuecomment-412003186
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes application of two new CVE patches
```
applying patch debian/patches/CVE-2018-8905.patch
patching file libtiff/tif_lzw.c
applying patch debian/patches/CVE-2018-10963.patch
patching file libtiff/tif_dirwrite.c
```
