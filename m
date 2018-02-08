From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: wrong compiler?
Date: Thu, 08 Feb 2018 07:51:52 +0000
Message-ID: <34135.c364029740@nixpkgs.nixlore.dev>
In-Reply-To: <34135@nixpkgs.nixlore.dev>
References: <34135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34135#issuecomment-364029740
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So upstream binary carries its own copy of LLVM and other things? I wonder if replacing them with symlinks to Nixpkgs-built ones in a FHS is a viable problem-localisation idea.
