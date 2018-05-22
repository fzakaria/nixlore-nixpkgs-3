From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: bump version and limit platforms
Date: Tue, 22 May 2018 00:28:37 +0000
Message-ID: <40902.c390825421@nixpkgs.nixlore.dev>
In-Reply-To: <40902@nixpkgs.nixlore.dev>
References: <40902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40902#issuecomment-390825421
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do freaky things to this on Android, and it's not built from this source alone. This is not meant to be packaged in Linux distributions. The current makefile even bails if you try.
