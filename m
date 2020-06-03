From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: improve support for crosscompiling to musl32
Date: Wed, 03 Jun 2020 23:32:35 +0000
Message-ID: <62817.rc434912504@nixpkgs.nixlore.dev>
In-Reply-To: <62817.patch.3a163f952702@nixpkgs.nixlore.dev>
References: <62817@nixpkgs.nixlore.dev> <62817.patch.3a163f952702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62817#discussion_r434912504
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/audit-strndupa-rawmemchr-compat.patch b/pkgs/os-specific/linux/audit/audit-strndupa-rawmemchr-compat.patch
> @@ -0,0 +1,141 @@
> +From d579a08bb1cde71f939c13ac6b2261052ae9f77e Mon Sep 17 00:00:00 2001
> +From: Steve Grubb <sgrubb@redhat.com>
> +Date: Tue, 26 Feb 2019 18:33:33 -0500
> +Subject: [PATCH] Add substitue functions for strndupa & rawmemchr

```suggestion
Subject: [PATCH] Add substitute functions for strndupa & rawmemchr
```
