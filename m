From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFE(nixos): Add generic target for internet accessibility
Date: Tue, 29 Oct 2019 15:01:58 +0000
Message-ID: <70960.c547465286@nixpkgs.nixlore.dev>
In-Reply-To: <70960@nixpkgs.nixlore.dev>
References: <70960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70960#issuecomment-547465286
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the consesus is that such a generic systemd target is hard-to-impossible to implement, then I agree, issue should be closed (workarounds may be specified in nixos.wiki page). Maybe let's hear more opinions, and close RFE if noone objects in, say, 6 months?

> How do you define "being online"?

`ping w3.org` should not fail: DNS works and www is reachable.
