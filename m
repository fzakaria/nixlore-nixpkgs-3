From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: various changes
Date: Fri, 15 Sep 2017 21:59:04 +0000
Message-ID: <29440.c329914039@nixpkgs.nixlore.dev>
In-Reply-To: <29440@nixpkgs.nixlore.dev>
References: <29440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29440#issuecomment-329914039
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd merge the hardened-config stuff without much hesitation. Note that initially it was only meant as a sandbox for testing potentially controversial features, so I'm kind of meh on adding more hardened variants apart from `latest`, but if somebody wants it then I'm not against it.

The features stuff looks okay to me but it's outside my purview.
