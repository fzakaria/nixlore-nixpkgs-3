From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Mon, 04 Nov 2019 20:39:41 +0000
Message-ID: <72401.c549536740@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-549536740
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>kbd is a candidate for a surgery that will remove all keymaps but qwerty, because who needs them in initramfs anyway.

People who want to type their encryption passphrase on their familiar layout, I think this is worth keeping or at least keeping the user's configured consoleKeymap.

That aside, great work!
