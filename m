From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libvirt, KVM USB redirection fails
Date: Sun, 21 Jan 2018 11:01:27 +0000
Message-ID: <27199.c359239935@nixpkgs.nixlore.dev>
In-Reply-To: <27199@nixpkgs.nixlore.dev>
References: <27199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27199#issuecomment-359239935
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If by auto redirection you mean automatically redirecting when you plug it in, I pleasantly discovered that's a thing by accident and it does in fact work with the udev solution. Presumably because it does keep it's ID.

Nice to hear that it's not generally broken on NixOS ;-) However, it's not a permission issue on my end. I have tried both, using `sudo` and granting access to my user via udev rules.
The issue for me is that virt-manager does not even attempt to redirect automatically, and I have to manually redirect each device.
