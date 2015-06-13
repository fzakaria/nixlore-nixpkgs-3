From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird fontforge dependency in NixOS headless image
Date: Sat, 13 Jun 2015 16:13:53 +0000
Message-ID: <8301.c111726601@nixpkgs.nixlore.dev>
In-Reply-To: <8301@nixpkgs.nixlore.dev>
References: <8301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8301#issuecomment-111726601
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not opposed to it building from source, as it seems to reduce the space of how things can vary. I'm just opposed to needing to do that for a headless image. I'll load minimal.nix into my EC2 image, but it doesn't feel like a very discoverable/sustainable way of doing things.
