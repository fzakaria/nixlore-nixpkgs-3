From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printing: fix CUPS `SetEnv` directive placement
Date: Thu, 30 May 2019 20:23:36 +0000
Message-ID: <59076.c497472584@nixpkgs.nixlore.dev>
In-Reply-To: <59076@nixpkgs.nixlore.dev>
References: <59076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59076#issuecomment-497472584
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nevermind, that patch was included in 2.2 as well:

https://github.com/apple/cups/commit/97cb566568a8c3a9c07c7ccec09f28f5c5015954

Thanks for tracking this down! I will backport it to 19.03
