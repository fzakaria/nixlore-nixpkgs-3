From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkd: fails non-deterministically with predictable interface names
Date: Tue, 17 Apr 2018 22:56:16 +0000
Message-ID: <39069.c382182845@nixpkgs.nixlore.dev>
In-Reply-To: <39069@nixpkgs.nixlore.dev>
References: <39069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39069#issuecomment-382182845
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that our udev rules for network interfaces are not in sync with what systemd upstream uses. 
So that bugs in our system are probably different from what other linux distributions report.
