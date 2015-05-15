From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Add isPc helper to replace (isi686 || isx86_64)
Date: Fri, 15 May 2015 16:11:37 +0000
Message-ID: <7846.c102450289@nixpkgs.nixlore.dev>
In-Reply-To: <7846@nixpkgs.nixlore.dev>
References: <7846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7846#issuecomment-102450289
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, dash is probably [more common](https://en.wikipedia.org/wiki/X86-64), so `isX86-64` and `isX86`, and perhaps also `isI686` to fix camelCase? If we're doing big renames, we should choose carefully. We might also keep the old names as deprecated aliases for some time to keep compatibility. @edolstra, others?
