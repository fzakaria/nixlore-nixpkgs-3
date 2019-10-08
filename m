From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shotwell: Segmentation fault on current master
Date: Tue, 08 Oct 2019 15:15:04 +0000
Message-ID: <70435.c539562138@nixpkgs.nixlore.dev>
In-Reply-To: <70435@nixpkgs.nixlore.dev>
References: <70435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70435#issuecomment-539562138
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly @Kjuvi, but without a backtrace with debug symbols I don't think we could tell.
Looking at their upstream tracker there's some serious issues
* https://gitlab.gnome.org/GNOME/shotwell/issues/164

Not sure if that's resolved, but with raw files there seems to be issues.

I'd just recommend people to use elementary-photos, it was fork of shotwell at some point anyway that for sure has feature parity (and CSD).
