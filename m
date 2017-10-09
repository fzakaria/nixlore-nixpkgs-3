From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon issue with latest kernel?
Date: Mon, 09 Oct 2017 07:05:01 +0000
Message-ID: <30188.c335079191@nixpkgs.nixlore.dev>
In-Reply-To: <30188@nixpkgs.nixlore.dev>
References: <30188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30188#issuecomment-335079191
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be the same as described here? https://github.com/NixOS/nixpkgs/pull/30196#issue-263658933

It's in staging but without binaries ATM; you may want to put just `mesa_drivers` into `packageOverrides` to avoid rebuilding too much.
