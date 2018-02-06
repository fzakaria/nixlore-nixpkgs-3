From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 05:50:47 +0000
Message-ID: <34645.rc166192744@nixpkgs.nixlore.dev>
In-Reply-To: <34645.r94226720@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.r94226720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166192744
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/net-snmp/CVE-2015-5621.patch b/pkgs/servers/monitoring/net-snmp/CVE-2015-5621.patch
> @@ -0,0 +1,132 @@
> +From 3714c5be3212d2af61545439eeb432e5d84a8d39 Mon Sep 17 00:00:00 2001

Can we not `fetchPatch` this?
