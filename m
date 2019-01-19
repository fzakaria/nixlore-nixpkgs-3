From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Sat, 19 Jan 2019 01:50:00 +0000
Message-ID: <53695.c455738521@nixpkgs.nixlore.dev>
In-Reply-To: <53695@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#issuecomment-455738521
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also might be nice to be enable gnome-flashback without gnome-shell. Maybe we could move most of the `gnome3.nix` to `gnome-common.nix` and then have `gnome3.nix` and `gnome-flashback` only containing `enable` and their own specific flags in, along with `imports = [ ./gnome-common.nix ];`.
