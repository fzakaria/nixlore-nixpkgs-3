From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.virtualboxGuestAdditions: fix hash
Date: Sun, 09 Dec 2018 21:26:09 +0000
Message-ID: <51793.c445573133@nixpkgs.nixlore.dev>
In-Reply-To: <51793@nixpkgs.nixlore.dev>
References: <51793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51793#issuecomment-445573133
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning The resulting JSON used to be the source of the hashes. But it got removed in https://github.com/NixOS/nixpkgs/commit/c20cc6d0b37b8330eb1bcdc0031b600f2665eb93.
