From: "r-darwish" <r-darwish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH login delayed by 25 seconds with pam_systemd(sshd:session): Failed to create session: Connection timed out
Date: Thu, 05 Apr 2018 13:09:42 +0000
Message-ID: <30348.c378930062@nixpkgs.nixlore.dev>
In-Reply-To: <30348@nixpkgs.nixlore.dev>
References: <30348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30348#issuecomment-378930062
X-GitHub-Login: r-darwish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not using NixOS nor Nix, but I had the same issue on Arch Linux when systemd 238 came. Downgrading back to systemd 237 solved it.
