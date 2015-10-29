From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv can't download gems from SSH
Date: Thu, 29 Oct 2015 16:31:03 +0000
Message-ID: <10694.c152236402@nixpkgs.nixlore.dev>
In-Reply-To: <10694@nixpkgs.nixlore.dev>
References: <10694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10694#issuecomment-152236402
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn't be trying to download anything except by `fetchurl` and other fixed-output derivations. Seems like something weird is going on, but the fix most likely isn't to bring `ssh` into scope :smile:
