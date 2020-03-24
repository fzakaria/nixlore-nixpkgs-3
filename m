From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor Browser: add-ons disabled on start
Date: Tue, 24 Mar 2020 16:27:26 +0000
Message-ID: <83096.c603347071@nixpkgs.nixlore.dev>
In-Reply-To: <83096@nixpkgs.nixlore.dev>
References: <83096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83096#issuecomment-603347071
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After deleting `$HOME/.local/share/tor-browser` and re-starting Tor Browser, this problem seems to have gone away. I'm not sure what caused it.
