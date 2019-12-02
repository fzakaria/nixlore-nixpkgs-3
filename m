From: "ertw" <ertw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cura is missing dependency on Qt5 stuff
Date: Mon, 02 Dec 2019 23:07:54 +0000
Message-ID: <56039.c560847704@nixpkgs.nixlore.dev>
In-Reply-To: <56039@nixpkgs.nixlore.dev>
References: <56039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56039#issuecomment-560847704
X-GitHub-Login: ertw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I wasn't able to reproduce this in 19.03 with `nixos.cura` (cura version: 3.6.0), but did encounter it with `nixos-unstable.cura` (cura version: 4.1.0). I just installed the qt components globally with `nix-env -iA nixos-unstable.qt5Full`, and that fixed the issue.
