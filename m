From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] MacOS support for gn and v8_6_x
Date: Tue, 17 Oct 2017 09:14:00 +0000
Message-ID: <30419.rc145071364@nixpkgs.nixlore.dev>
In-Reply-To: <30419.rc145063763@nixpkgs.nixlore.dev>
References: <30419@nixpkgs.nixlore.dev> <30419.rc145063763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30419#discussion_r145071364
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gn/apple_apsl.patch b/pkgs/development/tools/build-managers/gn/apple_apsl.patch
> @@ -0,0 +1,786 @@
> +diff -uNr a.orig/third_party/apple_apsl/CFBase.h a/third_party/apple_apsl/CFBase.h

I found that: https://chromium.googlesource.com/chromium/src/third_party/+/7b93eb6514e15b92eb8d8b1767b92612c12c3364/apple_apsl/ they provide a tarball download:
https://chromium.googlesource.com/chromium/src/third_party/+archive/7b93eb6514e15b92eb8d8b1767b92612c12c3364/apple_apsl.tar.gz
