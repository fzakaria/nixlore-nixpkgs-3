From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS RPi4 after reloading new config would still keep things from the installer config
Date: Wed, 08 Jan 2020 17:19:14 +0000
Message-ID: <73487.c572169684@nixpkgs.nixlore.dev>
In-Reply-To: <73487@nixpkgs.nixlore.dev>
References: <73487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73487#issuecomment-572169684
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diamondburned :wave: I built an image with your above method (fixes for `/var/empty` & `/boot` mount/population included). It did indeed seem to fix the `sshd` issue, as `/var/empty` was now present, however when I generate a config, switch to that, after reboot it seems I'm chucked back to the boot configuration of the installer.  

Would you mind sharing the `configuration.nix` you're using for your RPi4? I'm not sure what I'm missing :thinking:
