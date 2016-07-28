From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth Plasmoid needs bluez-qt to be installed
Date: Thu, 28 Jul 2016 16:32:02 +0000
Message-ID: <17344.c235950106@nixpkgs.nixlore.dev>
In-Reply-To: <17344@nixpkgs.nixlore.dev>
References: <17344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17344#issuecomment-235950106
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `hardware.bluetooth.enable = true;` and bluedevil.nix adds bluez-qt to propagatedUserEnvPkgs, but I am getting the qml missing error unless I add bluez-qt to `environment.systemPackages` as well. I'll make a minimal working example over the weekend.
