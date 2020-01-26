From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expose the gns proxy service as a configuration option
Date: Sun, 26 Jan 2020 13:10:01 +0000
Message-ID: <63971.c578500404@nixpkgs.nixlore.dev>
In-Reply-To: <63971@nixpkgs.nixlore.dev>
References: <63971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63971#issuecomment-578500404
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Outside of Nix this can be achieved with `gnunet-arm -i gns-proxy`
and it can be made to start automatically with `gnunet-config -s gns-proxy -o AUTOSTART -V YES`
 https://docs.gnunet.org/handbook/gnunet.html#Testing-the-GNS-setup
