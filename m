From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Add hardware.enableAllUdevRules
Date: Fri, 20 Sep 2019 21:30:43 +0000
Message-ID: <69168.c533715097@nixpkgs.nixlore.dev>
In-Reply-To: <69168@nixpkgs.nixlore.dev>
References: <69168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69168#issuecomment-533715097
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit weird, but I guess udev rules really don't cost much to install (right?), so this is probably fine. I also like how this removes those trivial udev modules.
