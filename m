From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List of all supported video drivers?
Date: Thu, 06 Aug 2020 13:29:31 +0000
Message-ID: <24801.c669927310@nixpkgs.nixlore.dev>
In-Reply-To: <24801@nixpkgs.nixlore.dev>
References: <24801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24801#issuecomment-669927310
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closest I got so far was `nix search xf86-video` which lists all video driver packages. The driver can be enabled by putting the last part of the name (for ex xf86-video-newport => newport) into videoDrivers as string
