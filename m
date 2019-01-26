From: "bchallenor" <bchallenor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vpnc does not work with systemd-resolved
Date: Sat, 26 Jan 2019 22:23:00 +0000
Message-ID: <54620.c457870974@nixpkgs.nixlore.dev>
In-Reply-To: <54620@nixpkgs.nixlore.dev>
References: <54620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54620#issuecomment-457870974
X-GitHub-Login: bchallenor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated `networkd` to `resolved` above. I think that is more correct because it is possible to use `networkd` without `resolved`.
