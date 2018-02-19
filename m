From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking-interfaces: add preferTempAddress option
Date: Mon, 19 Feb 2018 09:40:58 +0000
Message-ID: <34492.c366635668@nixpkgs.nixlore.dev>
In-Reply-To: <34492@nixpkgs.nixlore.dev>
References: <34492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34492#issuecomment-366635668
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ipv6` test [is broken on master](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.ipv6.x86_64-linux) and reverting this merge fixes it for me locally.  (I didn't look into _why_ it breaks.)
