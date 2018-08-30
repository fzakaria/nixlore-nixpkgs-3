From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools doesn't enable display autoscaling on Wayland
Date: Thu, 30 Aug 2018 09:49:12 +0000
Message-ID: <45751.c417260404@nixpkgs.nixlore.dev>
In-Reply-To: <45751@nixpkgs.nixlore.dev>
References: <45751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45751#issuecomment-417260404
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can try to add systemd.lib to `LD_LIBRARY_PATH`
