From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot set default cpu frequency governor
Date: Mon, 08 Jul 2019 14:36:09 +0000
Message-ID: <64368.c509251762@nixpkgs.nixlore.dev>
In-Reply-To: <64368@nixpkgs.nixlore.dev>
References: <64368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64368#issuecomment-509251762
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, that service should be enabled according to your config.

Stupid question: you did rebuild your system configuration, right?

Also there usually is an entry `powerManagement.cpuFreqGovernor = lib.mkDefault [..]` in hardware-configuration.nix, does that exist?
