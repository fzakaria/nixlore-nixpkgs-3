From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make polkit optional for a minimal gui system
Date: Thu, 04 Jun 2015 09:28:56 +0000
Message-ID: <8147.c108805866@nixpkgs.nixlore.dev>
In-Reply-To: <8147@nixpkgs.nixlore.dev>
References: <8147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8147#issuecomment-108805866
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: it fails to configure, searching for 185 or 17. The only newer one is 24, but I see even Arch uses polkit with 17. (Our default `spidermonkey` attribute is even older than all these.)
