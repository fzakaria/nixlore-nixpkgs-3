From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsyslog: 8.17.0 -> 8.21.0
Date: Sat, 03 Sep 2016 21:05:38 +0000
Message-ID: <18243.c244569714@nixpkgs.nixlore.dev>
In-Reply-To: <18243@nixpkgs.nixlore.dev>
References: <18243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18243#issuecomment-244569714
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split up the PR into smaller commits for each package update going from `fastjson` -> `librelp` -> `rsyslog` since both `fastjson` and `librelp` upgrades are required for the new `rsyslog` package to compile. Thanks!
