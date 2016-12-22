From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd: `systemctl stop` hangs
Date: Thu, 22 Dec 2016 14:20:27 +0000
Message-ID: <21357.c268808723@nixpkgs.nixlore.dev>
In-Reply-To: <21357@nixpkgs.nixlore.dev>
References: <21357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21357#issuecomment-268808723
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added services.timesyncd.enable = true; to my configuration.nix and it seemed to remove ntpd and included timesyncd. Is this correct way to proceed?
