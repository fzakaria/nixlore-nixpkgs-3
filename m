From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: auto-enable preferred display managers for DE's
Date: Sat, 26 Oct 2019 12:04:47 +0000
Message-ID: <71515.c546596753@nixpkgs.nixlore.dev>
In-Reply-To: <71515@nixpkgs.nixlore.dev>
References: <71515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71515#issuecomment-546596753
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xserver.displayManager.default` could be working, if its already working for desktopManager. although we have weird bugs there with xterm being enabled even though if another desktopManager was specified
