From: "kolbycrouch" <kolbycrouch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA freezes if xserver is not running
Date: Wed, 04 Mar 2020 03:20:24 +0000
Message-ID: <81359.c594304334@nixpkgs.nixlore.dev>
In-Reply-To: <81359@nixpkgs.nixlore.dev>
References: <81359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81359#issuecomment-594304334
X-GitHub-Login: kolbycrouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this has something to do with hardware.opengl.enable. It's automatically set to true when you declare services.xserver.enable = true AFAIK.
