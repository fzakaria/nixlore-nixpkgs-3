From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.16.0 -> 1.17.0
Date: Wed, 04 Sep 2019 04:20:32 +0000
Message-ID: <68048.c527733148@nixpkgs.nixlore.dev>
In-Reply-To: <68048@nixpkgs.nixlore.dev>
References: <68048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68048#issuecomment-527733148
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer thanks for testing it. netdata usually is executed through the [netdata module](https://github.com/NixOS/nixpkgs/blob/65000c0ff8f31b982c59fd65ab5421251239df4c/nixos/modules/services/monitoring/netdata.nix); but you could also execute it independently passing a custom configuration with `-c`.
