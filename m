From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix set-source-date-epoch-to-latest
Date: Mon, 25 Jan 2016 16:37:15 +0000
Message-ID: <12602.c174573469@nixpkgs.nixlore.dev>
In-Reply-To: <12602@nixpkgs.nixlore.dev>
References: <12602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12602#issuecomment-174573469
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the directory to `cd` into after unpacking. It's autodetected and set within `unpackPhase`, or it can be set explicitly. Oh, we actually have docs: http://nixos.org/nixpkgs/manual/#ssec-unpack-phase

Could it be that those cases somehow skip unpackPhase altogether?
