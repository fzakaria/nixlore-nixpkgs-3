From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Introduce nix.buildLocation option
Date: Sun, 19 Apr 2020 12:58:57 +0000
Message-ID: <83166.c616128610@nixpkgs.nixlore.dev>
In-Reply-To: <83166@nixpkgs.nixlore.dev>
References: <83166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83166#issuecomment-616128610
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes :) it is far worse. This affects every reboot. Sway segfaults for me when it cannot write to /tmp.
