From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Fri, 24 Aug 2018 17:45:09 +0000
Message-ID: <45075.c415831775@nixpkgs.nixlore.dev>
In-Reply-To: <45075@nixpkgs.nixlore.dev>
References: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075#issuecomment-415831775
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superm1 Not that I know about. The `sys/devices/pci0000:00/firmware_node/uid` does not exist on this system.

I'll try updating the firmware via another method and see if that creates that sysfs node.
