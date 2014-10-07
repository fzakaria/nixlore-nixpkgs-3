From: "qrilka" <qrilka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live cd chrashes when trying to install NixOS (live dvd version nixos-graphical-13.10.35450.912f584-x86_64-linux)
Date: Tue, 07 Oct 2014 06:19:48 +0000
Message-ID: <1224.c58141991@nixpkgs.nixlore.dev>
In-Reply-To: <1224@nixpkgs.nixlore.dev>
References: <1224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1224#issuecomment-58141991
X-GitHub-Login: qrilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@falsifian I have actually managed to get it going by manually editing kernel parameters for the installer (from the menu) and disabling nouveau.
BTW text-only version crashes just like the gui one - kernel module gets loaded (and failing) in both variants.
