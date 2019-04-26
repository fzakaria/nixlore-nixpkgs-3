From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.03] python3.pkgs.joblib fails to build due to test failure
Date: Fri, 26 Apr 2019 09:22:55 +0000
Message-ID: <60248.c486990443@nixpkgs.nixlore.dev>
In-Reply-To: <60248@nixpkgs.nixlore.dev>
References: <60248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60248#issuecomment-486990443
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I also reported and fixed these test failures in PR #57176 (never merged), so I would consider them reproducible, at least when running NixOS on BTRFS (or a LUKS volume).

@CMCDragonkai What file system are you using? Do you encrypt your hard drive or have file system level compression enabled?
