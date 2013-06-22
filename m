From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weston now compiles ! but I could not run it
Date: Sat, 22 Jun 2013 06:06:42 +0000
Message-ID: <649.c19851856@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649#issuecomment-19851856
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you manage some working solution, I'll help with the packaging so we at least don't burden those not running it too much.

From a quick search of mine, I believe it currently won't work with gallium drivers (I'm almost sure we build gallium nouveau). Arch seems to have a nice reference http://wiki.archlinux.org/index.php/Wayland
