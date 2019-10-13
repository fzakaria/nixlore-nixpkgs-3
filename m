From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix mysqlReplication test
Date: Sun, 13 Oct 2019 17:33:45 +0000
Message-ID: <61671.c541439100@nixpkgs.nixlore.dev>
In-Reply-To: <61671@nixpkgs.nixlore.dev>
References: <61671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61671#issuecomment-541439100
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests pass, but the following line is confusing:

> master# [ 29.153711] mysqld[796]: 2019-10-13 16:29:00 13 [Warning] Aborted connection 13 to db: 'unconnected' user: 'replicate' host: 'slave2' (A slave with the same server_uuid/server_id as this slave has co)

I'd be fine with still merging it, but if you have an idea what's causing this, even better.
