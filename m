From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caps lock indicator light does not work during stage 1 boot
Date: Sat, 22 Oct 2016 20:25:27 +0000
Message-ID: <12456.c255551824@nixpkgs.nixlore.dev>
In-Reply-To: <12456@nixpkgs.nixlore.dev>
References: <12456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12456#issuecomment-255551824
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not surprised that udev rules do not help in stage 1 boot with an encrypted root partition.
To made this work `kbd-ctrlllock` would have to be included in initramfs.
