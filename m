From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable hasn't updated for 2 weeks
Date: Mon, 03 Dec 2018 10:11:04 +0000
Message-ID: <49384.c443656352@nixpkgs.nixlore.dev>
In-Reply-To: <49384@nixpkgs.nixlore.dev>
References: <49384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49384#issuecomment-443656352
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There previously was a bug with curl that made the ipv6 test failed for more than a week (until 2018-11-30).

Last job is today (not completed but some tests already failed) : https://hydra.nixos.org/build/85309672

The jobs with errors are seemingly random and the error is nearly every time "error: timed out waiting for the VM to connect"

It seems that VMs may not have enough resources to complete tasks within timeout
