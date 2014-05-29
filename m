From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change stdenv on darwin to not set NIX_ENFORCE_PURITY
Date: Thu, 29 May 2014 20:23:10 +0000
Message-ID: <2788.c44580274@nixpkgs.nixlore.dev>
In-Reply-To: <2788@nixpkgs.nixlore.dev>
References: <2788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2788#issuecomment-44580274
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Hydra it should _only_ affect darwin. I just tested locally that stdenv hash is unchanged on x86_64-linux.
