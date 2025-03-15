From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-initrd: key sharing for encryption services
Date: Sat, 15 Mar 2025 19:46:47 +0000
Message-ID: <32279.c2726962728@nixpkgs.nixlore.dev>
In-Reply-To: <32279@nixpkgs.nixlore.dev>
References: <32279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32279#issuecomment-2726962728
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The one thing we can (and probably should) do is add `pam_keyinit.so` to more PAM services, like `login`. That would, I think, fix the issue pretty broadly.
