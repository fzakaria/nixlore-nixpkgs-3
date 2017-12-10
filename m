From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gcc: Modernize builder
Date: Sun, 10 Dec 2017 09:22:11 +0000
Message-ID: <32403.c350535317@nixpkgs.nixlore.dev>
In-Reply-To: <32403@nixpkgs.nixlore.dev>
References: <32403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32403#issuecomment-350535317
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Hydra this breaks some edge cases &ndash; probably those that don't have a `.lib` output, e.g. https://hydra.nixos.org/build/65731746
