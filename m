From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: allow bgSupport for windowManagers as well
Date: Sun, 28 May 2017 13:32:23 +0000
Message-ID: <26156.c304514999@nixpkgs.nixlore.dev>
In-Reply-To: <26156@nixpkgs.nixlore.dev>
References: <26156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26156#issuecomment-304514999
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you need this? If you're running a window manager without a large desktop (like gnome or kde), it IMO still makes sense to at least have a custom desktop session for which you can then use the existing attribute (like https://github.com/bennofs/etc-nixos/blob/61a5014477176ce40bbb7f04cc3d7241a22199c0/conf/desktop.nix#L63-L92)
