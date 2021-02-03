From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixopsUnstable: 1.7pre2764_932bf4 -> 2.0.0-pre
Date: Wed, 03 Feb 2021 14:55:32 +0000
Message-ID: <83548.c772569583@nixpkgs.nixlore.dev>
In-Reply-To: <83548@nixpkgs.nixlore.dev>
References: <83548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83548#issuecomment-772569583
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd expect these files to go in pkgs/applications/networking/cluster/, alongside terraform and docker-machine.

Indeed that makes more sense. I'll keep the old (nixops1) around where it is, but I'll move this new attribute elsewhere.
Eventually the old one will be removed anyway.
