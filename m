From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 0.68.1 -> 0.69.0
Date: Sat, 12 May 2018 02:15:20 +0000
Message-ID: <40375.c388523214@nixpkgs.nixlore.dev>
In-Reply-To: <40375@nixpkgs.nixlore.dev>
References: <40375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40375#issuecomment-388523214
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of things:

1. ```colorlog``` needs to be pinned at 3.1.4
2. I think we need a newer deluge as this versions spams ```ImportError: cannot import name 'FailedToReconnectException'``` when using a ```switch.deluge``` or ```sensor.deluge``` - haven't looked into it yet.
