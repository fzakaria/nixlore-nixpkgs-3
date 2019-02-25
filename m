From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amazon-init: add ec2.userData option to copy config only once (closes #41826)
Date: Mon, 25 Feb 2019 00:27:51 +0000
Message-ID: <52945.c466834713@nixpkgs.nixlore.dev>
In-Reply-To: <52945@nixpkgs.nixlore.dev>
References: <52945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52945#issuecomment-466834713
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nonce file location should be below some nix hierarchy

> nonce file should have some text

Done. I decided to put it under /etc/nixos so it's trivial to put there from the configuration via environment.etc.
I also added some tests, but since they still seem broken for me I couldn't check if they're actually any good.
