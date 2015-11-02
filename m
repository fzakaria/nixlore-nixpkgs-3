From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't fail if env-vars cannot be written to
Date: Mon, 02 Nov 2015 17:50:55 +0000
Message-ID: <10262.c153098694@nixpkgs.nixlore.dev>
In-Reply-To: <10262@nixpkgs.nixlore.dev>
References: <10262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10262#issuecomment-153098694
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, I think we can also just remove env-vars, since I don't think anybody uses this.

I quite like http://nixos.org/nix/manual/#sec-debug-build, though I certainly don't use it often. Typically I debug by other means, but I wouldn't remove the simple possibility to inspect the environment, as it costs us very little to keep (I think).
