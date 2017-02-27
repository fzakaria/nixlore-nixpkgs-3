From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch/test issue with GNOME
Date: Mon, 27 Feb 2017 07:14:11 +0000
Message-ID: <21439.c282644845@nixpkgs.nixlore.dev>
In-Reply-To: <21439@nixpkgs.nixlore.dev>
References: <21439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21439#issuecomment-282644845
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I don't see that error message in the journal. But "nixos-rebuild switch" on recent master kills the desktop. Some of the "switch'es" cause a restart of display-manager (so I can login immediately) while others have left me at the console and had to "sudo systemctl stop + start display-manager" to get it back.
