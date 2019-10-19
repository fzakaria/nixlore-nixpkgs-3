From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gnome3-flashback: init
Date: Sat, 19 Oct 2019 23:32:54 +0000
Message-ID: <71212.c544205909@nixpkgs.nixlore.dev>
In-Reply-To: <71212@nixpkgs.nixlore.dev>
References: <71212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71212#issuecomment-544205909
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really get why things have to be done in this way, can't you just do `gnome-flashback+wm` with x11?

The idea of https://github.com/NixOS/nixpkgs/issues/39871 was we would get rid of the old xserver module and just use DMs with session files.
