From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Host lookup fails when using wins nss plugin.
Date: Sat, 25 Apr 2020 22:30:20 +0000
Message-ID: <43607.c619449123@nixpkgs.nixlore.dev>
In-Reply-To: <43607@nixpkgs.nixlore.dev>
References: <43607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43607#issuecomment-619449123
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the systemd module works in htop and ps.

I can also confirm the winbind module (also Samba) with `getent passwd $REALM\\Administrator`

I'm not using wins, but I guess it'll also work.
