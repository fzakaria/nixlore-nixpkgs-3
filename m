From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] MacOS support for gn and v8_6_x
Date: Tue, 17 Oct 2017 09:03:15 +0000
Message-ID: <30419.rc145068652@nixpkgs.nixlore.dev>
In-Reply-To: <30419.rc145063763@nixpkgs.nixlore.dev>
References: <30419@nixpkgs.nixlore.dev> <30419.rc145063763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30419#discussion_r145068652
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gn/apple_apsl.patch b/pkgs/development/tools/build-managers/gn/apple_apsl.patch
> @@ -0,0 +1,786 @@
> +diff -uNr a.orig/third_party/apple_apsl/CFBase.h a/third_party/apple_apsl/CFBase.h

~~Do they support a svn checkout of just the subdirectory?~~ I looked to me like svn.
