From: "imxade" <imxade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow boot in subdirectory of a partition (working, asking for agreement)
Date: Sun, 24 Jul 2022 13:36:35 +0000
Message-ID: <3111.c1193320032@nixpkgs.nixlore.dev>
In-Reply-To: <3111@nixpkgs.nixlore.dev>
References: <3111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3111#issuecomment-1193320032
X-GitHub-Login: imxade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On usual distributions, that' possible by creating a custom module/hook for mkinitcpio/dracut.

Would also like to see **boot.subroot** option on nixos.
