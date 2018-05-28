From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.4.6 -> 2.4.7
Date: Mon, 28 May 2018 18:02:17 +0000
Message-ID: <41175.c392579571@nixpkgs.nixlore.dev>
In-Reply-To: <41175@nixpkgs.nixlore.dev>
References: <41175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41175#issuecomment-392579571
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wireshark-gtk` didn't build anymore (assertion failure) because 48a1345eaa1c added `withQt = true;` to `wireshark` in `top-level/all-packages.nix`. Fixed this in 382c20912ede5e0da7c3e0addd803762ef68f48c
