From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Tue, 21 Mar 2017 18:59:01 +0000
Message-ID: <24172.c288183878@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-288183878
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue on a desktop with the proprietary Nvidia driver (no bumblebee, `pkgs.linuxPackages.nvidia_x11`), so might not be unique to a specific driver. 

Switching to slim fixes my system.
