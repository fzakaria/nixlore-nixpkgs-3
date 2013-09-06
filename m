From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix texLiveFull on darwin
Date: Fri, 06 Sep 2013 08:37:29 +0000
Message-ID: <700.c23926344@nixpkgs.nixlore.dev>
In-Reply-To: <700@nixpkgs.nixlore.dev>
References: <700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/700#issuecomment-23926344
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed both commits, with some nontrivial changes.
Notably, I chose ruby19 for **all** platforms.

On 64-bit linux it seems to produce PDFs fine.
