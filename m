From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] calligra: 2.9.11 -> 3.0.1
Date: Sat, 09 Sep 2017 05:22:48 +0000
Message-ID: <29068.c328255613@nixpkgs.nixlore.dev>
In-Reply-To: <29068@nixpkgs.nixlore.dev>
References: <29068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29068#issuecomment-328255613
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds; neither 2.x nor 3.x will start for me unfortunately, though that might be "just" #13715 or something similar.

Nitpick: why did you drop `enableParallelBuilding`?  It must take ages to build without it.
