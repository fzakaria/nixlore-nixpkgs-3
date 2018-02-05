From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rspamd: worker configuration, socket activation and tests
Date: Mon, 05 Feb 2018 19:12:34 +0000
Message-ID: <34562.c363189868@nixpkgs.nixlore.dev>
In-Reply-To: <34562@nixpkgs.nixlore.dev>
References: <34562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34562#issuecomment-363189868
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test errors seem to be because rspamd has subtests so the selection path should be `tests.rspamd.bindports.x86_64-linux`.

With a selection path for each of `bindports`, `deprecated`, `ipv4only`, `ipv4only-socketActivated`, `simple`, `simple-socketActivated` and `socketActivation`
