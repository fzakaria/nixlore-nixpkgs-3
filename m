From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-online.target is reached before network is online
Date: Mon, 14 Feb 2022 12:48:44 +0000
Message-ID: <35567.c1039047130@nixpkgs.nixlore.dev>
In-Reply-To: <35567@nixpkgs.nixlore.dev>
References: <35567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35567#issuecomment-1039047130
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I remember, the workaround is to call `systemctl try-reload-or-restart` for needed services in something like `networking.dhcpcd.runHook`.
