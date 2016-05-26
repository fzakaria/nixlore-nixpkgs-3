From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsxr: init at 1.9.94
Date: Thu, 26 May 2016 18:33:49 +0000
Message-ID: <15712.c221956222@nixpkgs.nixlore.dev>
In-Reply-To: <15712@nixpkgs.nixlore.dev>
References: <15712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15712#issuecomment-221956222
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but I think adding so many patches to the nixpkgs repo is not a good idea.

You can use `fetchpatch` and just fetch them from https://anonscm.debian.org/cgit/pkg-games/pcsxr.git/tree/debian/patches?h=debian/1.9.94-2, e.g. https://anonscm.debian.org/cgit/pkg-games/pcsxr.git/plain/debian/patches/01_fix-i386-exec-stack.patch?h=debian/1.9.94-2.
