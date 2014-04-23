From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix steam on x86_64
Date: Wed, 23 Apr 2014 10:05:29 +0000
Message-ID: <2355.c41144382@nixpkgs.nixlore.dev>
In-Reply-To: <2355@nixpkgs.nixlore.dev>
References: <2355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2355#issuecomment-41144382
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great :) As said only (newer) games with 64bit binaries won't work. All bigger games like valves are 32bit only. Indie games like luftrausers, starbound or kerbal space offer 64 bit libs and will run with this patch.

Make sure to apply the referenced ldd patch for glibc_multi first or else a clean steam installation won't work.
