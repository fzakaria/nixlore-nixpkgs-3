From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/graphite: fix + cleanups
Date: Mon, 23 Mar 2020 05:47:43 +0000
Message-ID: <83005.r379146181@nixpkgs.nixlore.dev>
In-Reply-To: <83005@nixpkgs.nixlore.dev>
References: <83005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83005#pullrequestreview-379146181
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

```
[13 built, 13 copied (51.2 MiB), 7.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/83005
1 package blacklisted:
tests.nixos-functions.nixos-test

10 package built:
python27Packages.carbon python27Packages.txamqp python37Packages.carbon python37Packages.graphite-web python37Packages.txamqp python37Packages.waitress-django python38Packages.carbon python38Packages.graphite-web python38Packages.txamqp python38Packages.waitress-django
```
trusting the other reviewers and @lsix that the service works as intended

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
