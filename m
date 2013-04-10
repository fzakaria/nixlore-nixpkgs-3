From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Wed, 10 Apr 2013 07:16:15 +0000
Message-ID: <445.c16158951@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-16158951
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel that's the biggest disadvantage of PGO at the moment as it further slows down gcc's build. OTOH we should only rebuild it very rarely.
