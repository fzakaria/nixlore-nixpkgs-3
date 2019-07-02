From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cockpit
Date: Tue, 02 Jul 2019 12:34:06 +0000
Message-ID: <38161.c507656911@nixpkgs.nixlore.dev>
In-Reply-To: <38161@nixpkgs.nixlore.dev>
References: <38161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38161#issuecomment-507656911
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably only a subset will work. But I think there is some stuff in cockpit that is helpful even on NixOS:

- View journald logs and systemd services
- Manage virtual machines via libvirt
- Get a shell terminal from the  Web UI
- Some general system information like disk usage etc.

It's mostly read only stuff but I'm not sure how easy it is to only use parts of cockpit that would work.
