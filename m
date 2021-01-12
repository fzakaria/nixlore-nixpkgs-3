From: "erasmas" <erasmas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: devmon as distributed with udevil 0.4.4 is broken
Date: Tue, 12 Jan 2021 09:32:54 +0000
Message-ID: <35650.c758529272@nixpkgs.nixlore.dev>
In-Reply-To: <35650@nixpkgs.nixlore.dev>
References: <35650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35650#issuecomment-758529272
X-GitHub-Login: erasmas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the same issue yesterday when I tried devmon for automounting. devmon works fine when started manually but doesn't work as a systemd service. I couldn't find devmon service after running `nixos-rebuild switch` and `systemctl --type=service | grep devmon`.
