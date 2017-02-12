From: "rongcuid" <rongcuid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix/stlink update
Date: Sun, 12 Feb 2017 03:34:28 +0000
Message-ID: <22581.c279194293@nixpkgs.nixlore.dev>
In-Reply-To: <22581@nixpkgs.nixlore.dev>
References: <22581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22581#issuecomment-279194293
X-GitHub-Login: rongcuid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, after some `--no-ff` magic and now it should be fine. 

Note that I don't have time to test udev rules yet, but I am still interested in finding a way to inform the user to add the `services.udev` line in their config. Alternatively, I can write a module... But since I now shifted to `openocd`, I would probably not do that.
