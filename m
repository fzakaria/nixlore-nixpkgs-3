From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: make networking options configurable
Date: Thu, 18 Dec 2014 16:14:49 +0000
Message-ID: <5388.c67509944@nixpkgs.nixlore.dev>
In-Reply-To: <5388@nixpkgs.nixlore.dev>
References: <5388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5388#issuecomment-67509944
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I need to override the default (user networking) option.
So yes, I can use `virtualisation.qemu.options` and add a `virtualisation.qemu.defaultNetworkOptions` bool to turn them off, but I'm not sure that's nicer?
