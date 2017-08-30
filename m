From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: populate the nix database of the container nix store
Date: Wed, 30 Aug 2017 20:14:03 +0000
Message-ID: <28561.c326105637@nixpkgs.nixlore.dev>
In-Reply-To: <28561@nixpkgs.nixlore.dev>
References: <28561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28561#issuecomment-326105637
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh yeah, really nice improvement. Thanks.
 I then submitted a new patch with your implementation. I use `extraCommand` instead of `runAsRoot` to avoid the need of qemu. I hope that I don't miss something regarding `runAsRoot`.
