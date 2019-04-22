From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client asks to connect accounts after each reboot
Date: Mon, 22 Apr 2019 14:35:09 +0000
Message-ID: <60012.c485435077@nixpkgs.nixlore.dev>
In-Reply-To: <60012@nixpkgs.nixlore.dev>
References: <60012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60012#issuecomment-485435077
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@caugner this might be due to how nextcloud-client gets its keyring.

Anything interesting shown on the console on `nextcloud-client` startup?
How does your desktop environment look like?


Also see
https://github.com/nextcloud/desktop/issues/427
https://help.nextcloud.com/t/nextcloud-client-asks-for-password-every-time-it-starts/28591
