From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth Plasmoid needs bluez-qt to be installed
Date: Thu, 28 Jul 2016 18:44:40 +0000
Message-ID: <17344.c235987751@nixpkgs.nixlore.dev>
In-Reply-To: <17344@nixpkgs.nixlore.dev>
References: <17344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17344#issuecomment-235987751
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am getting the qml missing error unless I add bluez-qt to environment.systemPackages as well.

That's really weird; `bluedevil` propagates its `bluez-qt` dependency to the user environment...
