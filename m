From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add "/run/current-system/sw/bin" to the default search path returned by "getconf CS_PATH"
Date: Tue, 04 Jun 2013 07:48:17 +0000
Message-ID: <586.c18893954@nixpkgs.nixlore.dev>
In-Reply-To: <586@nixpkgs.nixlore.dev>
References: <586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586#issuecomment-18893954
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@civodul (if that's Ludovic, the nicks sometimes confuse me): why does this work on non-NixOS as well? I would think it also returns "/run/current-system/sw/bin:/bin:/usr/bin" as usually glibc on linux nix is pure, or not?
