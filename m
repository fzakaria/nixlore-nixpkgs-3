From: "corazza" <corazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start display-manager.service on LiveCD
Date: Tue, 03 Jul 2018 22:54:18 +0000
Message-ID: <10381.c402314496@nixpkgs.nixlore.dev>
In-Reply-To: <10381@nixpkgs.nixlore.dev>
References: <10381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10381#issuecomment-402314496
X-GitHub-Login: corazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wanted to try out NixOS and was hit by this issue as well with my Nvidia 1060 card. Trying to start the display manager results in three screen flickers, and a totally uninformative log (I could try and look more closely if someone tells me where). I tried both stable and unstable, booting through UEFI, I tried to boot the USB in legacy but I couldn't find that option (secure boot disabled, UEFI **or** legacy selected in Rufus when burning the image though, but there is still no legacy USB entry in my BIOS (Gigabyte MB)).

Does anyone have any idea what to do here, I'd really like to try this OS out?
