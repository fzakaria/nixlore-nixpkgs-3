From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: Wait for devices to settle, unblock nixos-unstable
Date: Tue, 21 Aug 2018 16:59:22 +0000
Message-ID: <45421.c414746741@nixpkgs.nixlore.dev>
In-Reply-To: <45421@nixpkgs.nixlore.dev>
References: <45421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45421#issuecomment-414746741
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also see https://github.com/NixOS/nixpkgs/pull/39329 which was opened when we hat this issue with networkd.

Also maybe `after = [ "systemd-udev-settle.service" ];`?
