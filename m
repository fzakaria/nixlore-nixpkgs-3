From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next
Date: Tue, 21 Aug 2018 10:43:49 +0000
Message-ID: <44867.c414631809@nixpkgs.nixlore.dev>
In-Reply-To: <44867@nixpkgs.nixlore.dev>
References: <44867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44867#issuecomment-414631809
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remaining regressions affecting multiple packages:
 - [x] something around `libtool --tag`  https://hydra.nixos.org/build/79858747
 - [x] `/homeless-shelter` around TeX Live https://hydra.nixos.org/build/79876544
 - [x] older firefox (and tor) versions https://hydra.nixos.org/build/79874738
