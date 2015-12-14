From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update containers.nix
Date: Mon, 14 Dec 2015 13:55:43 +0000
Message-ID: <11705.c164443911@nixpkgs.nixlore.dev>
In-Reply-To: <11705@nixpkgs.nixlore.dev>
References: <11705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11705#issuecomment-164443911
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we get rid of setting `networking.extraHosts`? Systemd's `nss_mymachines` provides the same functionality out of the box (see d73025a5fe56e765bcb82c0f3740958debeaf3ce).
