From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pynac: switch to python3
Date: Sun, 24 Nov 2019 20:42:10 +0000
Message-ID: <73722.c557925936@nixpkgs.nixlore.dev>
In-Reply-To: <73722@nixpkgs.nixlore.dev>
References: <73722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73722#issuecomment-557925936
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should ncurses maybe be propagated from python3?

That would result in every package needing python to receive ncurses as build-time dependency. That's a bit too much.
