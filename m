From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd does not start when listenAddresses is set to an bridge interface
Date: Mon, 03 Nov 2014 08:54:45 +0000
Message-ID: <4748.c61451827@nixpkgs.nixlore.dev>
In-Reply-To: <4748@nixpkgs.nixlore.dev>
References: <4748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4748#issuecomment-61451827
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens in other distros you can create a directory `/etc/systemd/system/sshd.service.d` and put there the override of `After` (which is what nixos does for you) :)
It's rather a systemd thing than nixos. You might argue that it survives deployment on other machines.
