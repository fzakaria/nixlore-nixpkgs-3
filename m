From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager with L2TP and IPSec VPN is tricky to configure under sway, and sometimes doesn't work
Date: Wed, 17 Jul 2019 13:56:00 +0000
Message-ID: <64965.c512265351@nixpkgs.nixlore.dev>
In-Reply-To: <64965@nixpkgs.nixlore.dev>
References: <64965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64965#issuecomment-512265351
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice find that the strongswan module does create that file!

I don't have the strongswan module enabled, it seems something else in the stack would periodically create this file?
