From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/installer: prevent race between parted and udev
Date: Sat, 22 Sep 2018 11:04:03 +0000
Message-ID: <47155.c423736307@nixpkgs.nixlore.dev>
In-Reply-To: <47155@nixpkgs.nixlore.dev>
References: <47155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47155#issuecomment-423736307
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example data point: In the [latest 18.09 Hydra eval](https://hydra.nixos.org/build/81815038#tabs-constituents) there are 5 installer test failures blocking the channel, and all of them show the kind of error addressed by this PR. So these changes can really improve things.
