From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mousepad segfault
Date: Sun, 20 Jul 2014 05:37:15 +0000
Message-ID: <3296.c49537759@nixpkgs.nixlore.dev>
In-Reply-To: <3296@nixpkgs.nixlore.dev>
References: <3296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3296#issuecomment-49537759
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that confirms mousepad is (likely) sensitive to contents of the nix-profile. That should still be considered a bug, although I see no way to fix it ATM.
