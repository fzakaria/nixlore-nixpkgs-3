From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-unfree: Cannot build with kernel 4.{2, 3}
Date: Mon, 23 May 2016 10:45:23 +0000
Message-ID: <9903.c220947134@nixpkgs.nixlore.dev>
In-Reply-To: <9903@nixpkgs.nixlore.dev>
References: <9903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9903#issuecomment-220947134
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer:
- `"ati_unfree"` is for fglrx
- `"ati"` is for xf86-video-ati
- I don't think amdgpu works on NixOS yet; I can look at compile-time stuff but I only have an old card so can't test running.
