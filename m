From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_network-manager:_1.10.6_=E2=86=92_1.12.0?=
Date: Tue, 24 Jul 2018 00:14:43 +0000
Message-ID: <43087.c407239282@nixpkgs.nixlore.dev>
In-Reply-To: <43087@nixpkgs.nixlore.dev>
References: <43087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43087#issuecomment-407239282
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar the first one is already covered by #44037.
As for the second one, I couldn't reproduce here - my nm-applet show's a "Configure VPN…" below the "VPN Connections" menu item, which does open nm-connection-editor, from which I seem to be able to import a new VPN connection the file selection dialog without it flashing and exiting immediatly.
