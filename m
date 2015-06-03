From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot messages no longer shown during boot
Date: Wed, 03 Jun 2015 06:19:31 +0000
Message-ID: <8139.c108207934@nixpkgs.nixlore.dev>
In-Reply-To: <8139@nixpkgs.nixlore.dev>
References: <8139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8139#issuecomment-108207934
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try passing boot.debug1 to the kernel command line and see if you get a shell in the stage 1. I think the graphical display is just laggy on the bios version.
