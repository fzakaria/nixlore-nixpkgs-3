From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: fix service so it works with mysql80 package
Date: Sat, 21 Mar 2020 12:27:05 +0000
Message-ID: <83042.c602037237@nixpkgs.nixlore.dev>
In-Reply-To: <83042@nixpkgs.nixlore.dev>
References: <83042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83042#issuecomment-602037237
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I run the `mysql` service with `mysql80` locally on NixOS `20.03-beta` everything works fine, but running the test seems to fault out... @orivej-nixos @orivej as the maintainer of `mysql80` do you have any ideas? Are you running `mysql80` at all? Presumably not with the NixOS service because it is broken...
