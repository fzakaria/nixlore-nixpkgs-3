From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] An importable modulesPath, once again
Date: Mon, 08 Jun 2015 17:54:27 +0000
Message-ID: <8204.c110091584@nixpkgs.nixlore.dev>
In-Reply-To: <8204@nixpkgs.nixlore.dev>
References: <8204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8204#issuecomment-110091584
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, just waiting on @nbp then.

@edolstra I still think there's a legitimate use case for this thing, and that's the one I'm encountering with my EC2 image: if I want to both build an image/VM test from a config (in my current tree) and copy that config into the resulting image (will be in /etc/nixos) for maximum realism/avoiding DRY, I don't think I have another option. Am I missing a good way to make that work?
