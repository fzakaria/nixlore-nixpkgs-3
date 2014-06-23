From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adjusting screen brightness in GNOME 3.12 causes endless password prompt loop
Date: Mon, 23 Jun 2014 16:23:51 +0000
Message-ID: <2908.c46867573@nixpkgs.nixlore.dev>
In-Reply-To: <2908@nixpkgs.nixlore.dev>
References: <2908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2908#issuecomment-46867573
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if you launch `/nix/store/*gnome-settings*3.12*/libexec/gsd-backlight-helper --set-brightness 7` ?
