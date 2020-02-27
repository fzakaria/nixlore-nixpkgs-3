From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Fix gcc multi line libc-cflags
Date: Thu, 27 Feb 2020 20:28:48 +0000
Message-ID: <81191.c592161563@nixpkgs.nixlore.dev>
In-Reply-To: <81191@nixpkgs.nixlore.dev>
References: <81191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81191#issuecomment-592161563
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either seems OK to me and very unlikely to break anything.  I can confirm this PR fixes the broken `libstdcxx5` build.
