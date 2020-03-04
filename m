From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.callPackages(With): guard against a repeated mistake
Date: Wed, 04 Mar 2020 11:05:31 +0000
Message-ID: <81713.c594458509@nixpkgs.nixlore.dev>
In-Reply-To: <81713@nixpkgs.nixlore.dev>
References: <81713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81713#issuecomment-594458509
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other option could be to merge these functions and automatically choose the right of the two variants (single package or a set of them).
