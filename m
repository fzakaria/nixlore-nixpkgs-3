From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Generated network configuration breaks resolved DBus API
Date: Sat, 26 Oct 2019 20:03:32 +0000
Message-ID: <18962.c546635036@nixpkgs.nixlore.dev>
In-Reply-To: <18962@nixpkgs.nixlore.dev>
References: <18962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18962#issuecomment-546635036
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli The problem with `localhost` has disappeared now, thanks! I have created a PR for the DHCP issue https://github.com/NixOS/nixpkgs/pull/72044
