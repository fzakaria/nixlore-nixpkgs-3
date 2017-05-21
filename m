From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.19p2 -> 1.8.20
Date: Sun, 21 May 2017 22:33:31 +0000
Message-ID: <25872.c302967961@nixpkgs.nixlore.dev>
In-Reply-To: <25872@nixpkgs.nixlore.dev>
References: <25872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25872#issuecomment-302967961
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can check https://www.sudo.ws/stable.html for potentially interesting tidbits; having briefly scanned it, the only thing that jumps out at me is fixing a user-after-free in the sssd backend.
