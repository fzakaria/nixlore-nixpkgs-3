From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot set default cpu frequency governor
Date: Mon, 08 Jul 2019 21:52:21 +0000
Message-ID: <64368.c509406035@nixpkgs.nixlore.dev>
In-Reply-To: <64368@nixpkgs.nixlore.dev>
References: <64368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64368#issuecomment-509406035
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Stupid question: you did rebuild your system configuration, right?

Yes, I did. :wink: 

> Also there usually is an entry `powerManagement.cpuFreqGovernor = lib.mkDefault [..]` in 
hardware-configuration.nix, does that exist?

I removed it. It was set to `performance`. Should it make a difference? Should I add it again?
