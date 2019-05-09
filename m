From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Thu, 09 May 2019 08:49:20 +0000
Message-ID: <60422.c490816179@nixpkgs.nixlore.dev>
In-Reply-To: <60422@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#issuecomment-490816179
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have moved the packages containing device-tree files. I'll next test exactly what the compatibility is between linux kernels, rpi kernels and `raspberrypifw`. If there are significant issues, we may want to add a `deviceTrees` to `kernelPackages_xyz`, so we can have easy access to `.dtbs` matching a particular kernel?
