From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caps lock indicator light does not work during stage 1 boot
Date: Mon, 24 Jul 2017 00:02:07 +0000
Message-ID: <12456.c317291921@nixpkgs.nixlore.dev>
In-Reply-To: <12456@nixpkgs.nixlore.dev>
References: <12456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12456#issuecomment-317291921
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: This is resolved with `boot.initrd.availableKernelModules = [ "input_leds" ];`

In the event that anyone on the planet except me cared, you're welcome. :)
