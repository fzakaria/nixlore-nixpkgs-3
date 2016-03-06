From: "Adjective-Object" <Adjective-Object@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdo: from 0.3 -> 0.5
Date: Sun, 06 Mar 2016 13:49:48 +0000
Message-ID: <13704.c192891008@nixpkgs.nixlore.dev>
In-Reply-To: <13704@nixpkgs.nixlore.dev>
References: <13704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13704#issuecomment-192891008
X-GitHub-Login: Adjective-Object
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I was trying to fetch the tarball for the version 0.5 release last night, the xdo that was built was still version 0.3. I've just tested it now an building against the the release tarball works fine. In all likelihood, I was probably accidentally building against master at the time.

I switched back to fetchurl and squashed the changes into the original commit. The build products still work, it still builds in chroot, and it still passes nox-review.
