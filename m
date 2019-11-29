From: "arafangion" <arafangion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.qt5.full can't run the qml qtquick hello world.
Date: Fri, 29 Nov 2019 08:45:05 +0000
Message-ID: <51990.c559708613@nixpkgs.nixlore.dev>
In-Reply-To: <51990@nixpkgs.nixlore.dev>
References: <51990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51990#issuecomment-559708613
X-GitHub-Login: arafangion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an update to the "technical details" section, I now have: 

arahael@nixos ~/s/test> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69, NixOS, 19.03.173669.27f48796194 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173669.27f48796194"`
 - channels(arahael): `"unstable-20.03pre203172.0ee0489d42e, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
