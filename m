From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-firmware: enable cross compilation
Date: Fri, 28 Jun 2019 05:56:18 +0000
Message-ID: <63866.c506611504@nixpkgs.nixlore.dev>
In-Reply-To: <63866@nixpkgs.nixlore.dev>
References: <63866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63866#issuecomment-506611504
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, now your command for building for raspi and `nix build -f . alsa-firmware --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }'` works.
