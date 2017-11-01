From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Wed, 01 Nov 2017 19:41:26 +0000
Message-ID: <22211.c341216727@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-341216727
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue bit me - now how do I resize my existing EBS volume?

> I've found that `autoResize` should be enabled

How?

We appear to be talking about [this NixOS option](https://nixos.org/nixos/options.html#autoresize) but I'm not sure how to set it, since NixOps is the one generating the `fileSystems` config.
