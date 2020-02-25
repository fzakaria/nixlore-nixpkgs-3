From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update tensorflow (1.15.1) to work with glibc 2.3 and bazel_1
Date: Tue, 25 Feb 2020 21:00:16 +0000
Message-ID: <81035.c591066602@nixpkgs.nixlore.dev>
In-Reply-To: <81035@nixpkgs.nixlore.dev>
References: <81035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81035#issuecomment-591066602
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andir, for some reason the SHA doesn't mismatch when I try to build without CUDA. I had to update it after the glibc patch though.

You mean the fixed output hash doesn't mismatch? You will have to invalidate it manually (once).
