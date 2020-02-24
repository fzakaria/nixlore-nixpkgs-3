From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rngd: fix clean shutdown
Date: Mon, 24 Feb 2020 15:55:01 +0000
Message-ID: <80920.c590398920@nixpkgs.nixlore.dev>
In-Reply-To: <80920@nixpkgs.nixlore.dev>
References: <80920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80920#issuecomment-590398920
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`atop 0` shows around 24s of user time consumed since startup at this moment; ~perhaps it was a little less right after boot~.  EDIT: I freshly rebooted and got around 21s at a point 1-2 minutes after pushing the power button.
