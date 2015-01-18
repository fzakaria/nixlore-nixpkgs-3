From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Enable /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 12:01:05 +0000
Message-ID: <5819.c70405503@nixpkgs.nixlore.dev>
In-Reply-To: <5819@nixpkgs.nixlore.dev>
References: <5819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5819#issuecomment-70405503
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti is right, I'll try to make that the `services.rc-local` can be advanced by making the `/etc/rc.local` file static and its contents to be generated based on the `services.rc-local.localCommands = '' '';` in `configuration.nix`
