From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualbox-guest: support VMSVGA graphics adapter
Date: Tue, 19 May 2020 23:04:14 +0000
Message-ID: <86473.c631132770@nixpkgs.nixlore.dev>
In-Reply-To: <86473@nixpkgs.nixlore.dev>
References: <86473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86473#issuecomment-631132770
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK the VBoxVGA model is somewhat deprecated / in maintenance mode, so switching to VMSVGA is the right choice.

I've also verified that the screen resizing now works with VMSVGA
