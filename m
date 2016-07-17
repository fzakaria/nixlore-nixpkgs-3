From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxx_rebirth: Mark license as nonfree.
Date: Sun, 17 Jul 2016 01:25:02 +0000
Message-ID: <16852.c233159949@nixpkgs.nixlore.dev>
In-Reply-To: <16852@nixpkgs.nixlore.dev>
References: <16852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16852#issuecomment-233159949
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, intuitively, it'd be "unfree", but the [documentation](https://nixos.org/nixpkgs/manual/#sec-meta-license) says that "unfree" means

> You can build it yourself, but you cannot redistribute the output of the derivation. Thus it cannot be included in the Nixpkgs channel.

I don't think that describes this package ... anyway, it's probably safer to use "unfree" here.
