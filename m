From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade causes high cpu and memory load
Date: Tue, 28 Jul 2020 11:47:20 +0000
Message-ID: <77971.c664993388@nixpkgs.nixlore.dev>
In-Reply-To: <77971@nixpkgs.nixlore.dev>
References: <77971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77971#issuecomment-664993388
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pasqui23 did you want to fiddle around with the `systemd` service at all? See my previous comment:

> Did anyone try playing around with the `systemd.services.nixos-upgrade` service? I feel like using [this](https://unix.stackexchange.com/a/495013) as a starting place is going to yield results... but have not tried myself.
