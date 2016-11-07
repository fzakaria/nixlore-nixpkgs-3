From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: `fetchpatch` -> `fetchurl` (followup to #20206)
Date: Mon, 07 Nov 2016 07:12:38 +0000
Message-ID: <20208.c258762469@nixpkgs.nixlore.dev>
In-Reply-To: <20208@nixpkgs.nixlore.dev>
References: <20208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20208#issuecomment-258762469
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a common thing to do, I believe. `nix-prefetch-url -A` is nice but it doesn't really work for lists.
