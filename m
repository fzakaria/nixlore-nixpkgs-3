From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Questions / issues about cross-compiling
Date: Mon, 16 May 2016 09:36:32 +0000
Message-ID: <15461.c219386657@nixpkgs.nixlore.dev>
In-Reply-To: <15461@nixpkgs.nixlore.dev>
References: <15461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15461#issuecomment-219386657
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I analyzed the worst of this on https://github.com/NixOS/nixpkgs/issues/14965.

I think that during build time at least you can reliably detect cross-compilation by `if [ -z "$crossConfig" ]; then...`
