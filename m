From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium build cycling on Hydra
Date: Tue, 30 Oct 2018 09:22:49 +0000
Message-ID: <49442.c434227820@nixpkgs.nixlore.dev>
In-Reply-To: <49442@nixpkgs.nixlore.dev>
References: <49442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49442#issuecomment-434227820
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at job lists (e.g. [trunk](https://hydra.nixos.org/job/nixpkgs/trunk/chromium.x86_64-linux)), it always started exactly on 69 -> 70 bump, both on master and 18.09, so we could most likely avoid the problem temporarily by reverting that bump.
