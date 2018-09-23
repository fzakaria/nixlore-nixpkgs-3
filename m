From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: 1.4.1 -> 1.6.3
Date: Sun, 23 Sep 2018 09:50:48 +0000
Message-ID: <47186.c423804537@nixpkgs.nixlore.dev>
In-Reply-To: <47186@nixpkgs.nixlore.dev>
References: <47186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47186#issuecomment-423804537
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji I can build `beegfs` as well as the test `nixos/tests/beegfs.nix` successfully for this PR. Influxdb is only used in the monitoring service in `beegfs`. I think the update is fine.
