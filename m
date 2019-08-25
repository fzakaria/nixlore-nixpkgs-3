From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix firefox 60
Date: Sun, 25 Aug 2019 07:30:46 +0000
Message-ID: <67426.c524608231@nixpkgs.nixlore.dev>
In-Reply-To: <67426@nixpkgs.nixlore.dev>
References: <67426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67426#issuecomment-524608231
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, `rust-bindgen` also [seems affected by this error](https://hydra.nixos.org/build/99244040).  We could switch it to older rust as well, but I'd assume it's better to fix by updating, if possible; /cc maintainer @ralith.
