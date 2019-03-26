From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics not working during NixOS Install
Date: Tue, 26 Mar 2019 19:18:12 +0000
Message-ID: <58275.c476807622@nixpkgs.nixlore.dev>
In-Reply-To: <58275@nixpkgs.nixlore.dev>
References: <58275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58275#issuecomment-476807622
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just out of curiosity, does this happen with all outputs? HDMI, VGA, and DVI?

EDIT:
Which version of NixOS are you using? Could you SSH into that box once it's running and check dmesg output as well as your NixOS version using `nix-shell -p nix-info --run "nix-info -m"`
