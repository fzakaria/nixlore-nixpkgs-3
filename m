From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nrsc5: init at 20171129
Date: Thu, 21 Dec 2017 16:44:07 +0000
Message-ID: <32926.rc158324381@nixpkgs.nixlore.dev>
In-Reply-To: <32926.rc158232253@nixpkgs.nixlore.dev>
References: <32926@nixpkgs.nixlore.dev> <32926.rc158232253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32926#discussion_r158324381
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/faad2/faad2-hdc-support.patch b/pkgs/development/libraries/faad2/faad2-hdc-support.patch
> @@ -0,0 +1,644 @@
> +From 176e496b2a5461af122e20054079887b0b3d46a8 Mon Sep 17 00:00:00 2001

The patch is from the nrsc5 package itself, which pulls from https://github.com/dsvensson/faad2
during the build process and applies the patch. An alternative solution would be
to add a separate package faad2-hdc, which is build from dsvensson faad2 branch.
