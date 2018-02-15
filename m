From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Safe" auto-upgrades
Date: Thu, 15 Feb 2018 20:55:41 +0000
Message-ID: <34902.c366058646@nixpkgs.nixlore.dev>
In-Reply-To: <34902@nixpkgs.nixlore.dev>
References: <34902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34902#issuecomment-366058646
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you'd prefer to have a hydra instance that does the extra tests in VM, and you only auto-upgrade **after** those checks pass.  Rollbacks seem more suitable for emergency situations that weren't handled automatically.   _EDIT: oh, NixOS is being used in Akamai :-)_
