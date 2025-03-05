From: "12-G" <12-G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub: Can't set Gfx mode
Date: Wed, 05 Mar 2025 08:57:22 +0000
Message-ID: <86207.c2700271496@nixpkgs.nixlore.dev>
In-Reply-To: <86207@nixpkgs.nixlore.dev>
References: <86207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86207#issuecomment-2700271496
X-GitHub-Login: 12-G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Update:** I rebooted and ran the `videoinfo` from grub CLI and discovered that the `xrandr` reported resolution of `960x540` wasn't listed. After changing to one of the listed resolutions (eg. `1024x768`) I got it to work.

Sorry, I am a bit confused. Can you explain it a bit more detailed? 
Is you change to the listed resolutions done in your nix file or in the grub CLI?
