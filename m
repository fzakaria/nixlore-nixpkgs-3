From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Disable hugepages for redis via sysctl and not via a systemd-oneshot
Date: Mon, 21 Oct 2019 20:52:44 +0000
Message-ID: <71584.c544702898@nixpkgs.nixlore.dev>
In-Reply-To: <71584@nixpkgs.nixlore.dev>
References: <71584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71584#issuecomment-544702898
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build nixosTests.nextcloud.with-postgresql-and-redis
