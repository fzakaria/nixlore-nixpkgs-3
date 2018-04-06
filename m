From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard layout defaults to QWERTY in display managers
Date: Fri, 06 Apr 2018 14:35:04 +0000
Message-ID: <38481.c379272504@nixpkgs.nixlore.dev>
In-Reply-To: <38481@nixpkgs.nixlore.dev>
References: <38481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38481#issuecomment-379272504
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with the configuration listed above, using `nixos-rebuild build-vm -I nixpkgs=$HOME/Projects/nixpkgs -I nixos-config=gdm-test.nix`. I only changed the DM attribute each time. Deleted `nixos.qcow2` file before each attempt so there should be no other configuration.
