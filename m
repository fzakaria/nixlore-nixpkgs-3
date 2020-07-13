From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: greetd
Date: Mon, 13 Jul 2020 17:48:40 +0000
Message-ID: <87603.c657700346@nixpkgs.nixlore.dev>
In-Reply-To: <87603@nixpkgs.nixlore.dev>
References: <87603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87603#issuecomment-657700346
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started looking into packaging this, and building it was easy, but I've been having troubles in the NixOS module trying to launch the session defined in `services.xserver.displayManager.defaultSession` for agretty.

Does anyone else have more experience setting up display managers in NixOS?
