From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Sat, 29 Feb 2020 03:48:08 +0000
Message-ID: <81327.c592850603@nixpkgs.nixlore.dev>
In-Reply-To: <81327@nixpkgs.nixlore.dev>
References: <81327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81327#issuecomment-592850603
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems I don't need to modprobe drm anymore - might have been I tested with a too old nixpkgs checkout that didn't contain the fix, not sure. Tests seem to succeed ;-)
