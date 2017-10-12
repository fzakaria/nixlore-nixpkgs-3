From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building images doesn't work with Nix 1.12 on NixOS
Date: Thu, 12 Oct 2017 12:05:13 +0000
Message-ID: <28768.c336109343@nixpkgs.nixlore.dev>
In-Reply-To: <28768@nixpkgs.nixlore.dev>
References: <28768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28768#issuecomment-336109343
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so adding `faketime` will likely fix this (I verified by manually changing timestamps on an image I had running), you're right @dezgeg. I'll try to get a patch into master and 17.09 later today and @edolstra has agreed to generate new 17.09 AMIs with the patch once it's in.
