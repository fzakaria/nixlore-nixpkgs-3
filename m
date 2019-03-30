From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC segfaults on opening of a file
Date: Sat, 30 Mar 2019 16:38:59 +0000
Message-ID: <45508.c478262448@nixpkgs.nixlore.dev>
In-Reply-To: <45508@nixpkgs.nixlore.dev>
References: <45508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45508#issuecomment-478262448
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is related to the system's [`hardware.opengl.extraPackages`](https://nixos.org/nixos/options.html#hardware.opengl) options. I'm not sure which subset is required, but probably at least `vaapiVdpau`, possibly `libvdpau-va-gl` and others?
