From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Enable trim by default
Date: Sat, 28 Sep 2019 15:48:24 +0000
Message-ID: <69672.c536200928@nixpkgs.nixlore.dev>
In-Reply-To: <69672@nixpkgs.nixlore.dev>
References: <69672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69672#issuecomment-536200928
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not to let "lower end devices" fool anyone: The fastest devices on the market are NVMe, and all the ones I've found guidance for say to use periodic trim, not continuous.
