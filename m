From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build util-linux with systemd support.
Date: Mon, 14 Dec 2015 11:36:52 +0000
Message-ID: <11637.c164416047@nixpkgs.nixlore.dev>
In-Reply-To: <11637@nixpkgs.nixlore.dev>
References: <11637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11637#issuecomment-164416047
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are already 2 variants of util-linux in nixpkgs, utillinux and utillinuxCurses

one solution would be to have systemd depend on the light version, then put the full version into systemPackages
