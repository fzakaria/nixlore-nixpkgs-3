From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yoda: 1.6.5 -> 1.6.6, provide version with ROOT
Date: Mon, 01 May 2017 09:07:32 +0000
Message-ID: <24583.c298308464@nixpkgs.nixlore.dev>
In-Reply-To: <24583@nixpkgs.nixlore.dev>
References: <24583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24583#issuecomment-298308464
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `nix-prefetch-url -A` would work fine with `fetchpatch`, but it won't work with lists &ndash; and you typically use it in the `patches` list.
