From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add udev rules for Ledger devices
Date: Sat, 05 May 2018 06:54:15 +0000
Message-ID: <39950.c386784780@nixpkgs.nixlore.dev>
In-Reply-To: <39950@nixpkgs.nixlore.dev>
References: <39950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39950#issuecomment-386784780
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, trying out your rules on my NixOS doesn't work. It only works if I explicitly set `OWNER="cmcdragonkai"`. I monitor the udevadm, and it shows that it adds the device, and everything else is correct, but the Ledger Manager is just stuck. If I add the owner rule, everything just works.

Is there something that's meant to happen with `uaccess` that requires a prompt or something? I'm not running a normal DE, I'm running XMonad if that helps.
