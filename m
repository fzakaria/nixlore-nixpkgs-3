From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] iwd: 0.22 -> 1.0
Date: Mon, 18 Nov 2019 12:53:24 +0000
Message-ID: <72321.c555002730@nixpkgs.nixlore.dev>
In-Reply-To: <72321@nixpkgs.nixlore.dev>
References: <72321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72321#issuecomment-555002730
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought this was blocked because of incompatibilities with Network Manager's API.. Does it mean NM's users who use IWD will get disconnected in their next `nixos-rebuild` upgrade? Or did they patch NM as well?

Well I don't think NM was patched. They can still roll back though, so its not too bad I guess.
