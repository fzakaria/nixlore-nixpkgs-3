From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MailSender: init at 0.903
Date: Thu, 06 Dec 2018 13:58:47 +0000
Message-ID: <50933.c444879260@nixpkgs.nixlore.dev>
In-Reply-To: <50933@nixpkgs.nixlore.dev>
References: <50933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50933#issuecomment-444879260
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b I agree that patching upstream is better. However, in my efforts to improve nixpkgs I'd like to minimize 'yak shaving'. I ran into this as part of upgrading `net-snmp` per request #48099 and found the the `checkbandwidth` output didn't work. I'd like to commit this so I can work on #48099 and leave upstream or another user to fix the deprecation. I'm not a user of `checkbandwidth` or even `net-snmp`, I'm just trying to contribute back and learn about Nix.

Upstream bug: https://sourceforge.net/p/net-snmp/bugs/2905/
