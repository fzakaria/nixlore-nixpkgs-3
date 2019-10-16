From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gnome3-flashback: init
Date: Wed, 16 Oct 2019 00:22:52 +0000
Message-ID: <71212.c542457502@nixpkgs.nixlore.dev>
In-Reply-To: <71212@nixpkgs.nixlore.dev>
References: <71212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71212#issuecomment-542457502
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I should move the session tests into a subdir `gnome3`
```
flashback.nix
xorg.nix
default.nix (wayland default)
```

I might also want to hold off merging right away, the test script could be more flashback specific and check if those components are ok.
