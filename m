From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.03] nomachine-client: 6.5.6 -> 6.7.6
Date: Thu, 20 Jun 2019 20:01:13 +0000
Message-ID: <63292.r252503261@nixpkgs.nixlore.dev>
In-Reply-To: <63292@nixpkgs.nixlore.dev>
References: <63292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63292#pullrequestreview-252503261
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by running `nix-build /path/to/nixpkgs/ -A nomachine-client -I "nixpkgs=/path/to/nixpkgs"; result/bin/nxplayer`. Remoting with sound works fine.

Reviewed-by: talyz <talyz@users.noreply.github.com>
