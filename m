From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sat, 21 Sep 2019 14:01:33 +0000
Message-ID: <69175.c533800296@nixpkgs.nixlore.dev>
In-Reply-To: <69175@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#issuecomment-533800296
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service has some issues building in a vm, not sure what's wrong.
`value is a boolean while a set was expected, at /mnt/hdd1/home/okina/Documents/Development/nixpkgs/lib/modules.nix:219:25`
Seems to be only for the bool and int options, I have no idea what I'm missing.
