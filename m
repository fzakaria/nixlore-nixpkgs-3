From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: enable cgroup accounting
Date: Mon, 19 Aug 2019 14:52:18 +0000
Message-ID: <66922.c522611057@nixpkgs.nixlore.dev>
In-Reply-To: <66922@nixpkgs.nixlore.dev>
References: <66922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66922#issuecomment-522611057
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak can we add a generic test to `nixos/tests/systemd.nix` that checks if `systemd.enableCgroupAccounting` actually works, and to what extend?
