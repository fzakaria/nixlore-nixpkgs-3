From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: bump version and limit platforms
Date: Tue, 22 May 2018 00:43:23 +0000
Message-ID: <40902.c390827477@nixpkgs.nixlore.dev>
In-Reply-To: <40902@nixpkgs.nixlore.dev>
References: <40902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40902#issuecomment-390827477
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, as a matter of dependencies, wireguard-tools should have dependencies now depending on the platform. It should depend on the wireguard module package on Linux and the wireguard-go package on Darwin.

-----

Based on your comment, "this package was introduced by a Darwin user," I added instructions to https://www.wireguard.com/install about nixOS on darwin. Could you let me know if those look correct?
