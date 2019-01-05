From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fwupd: 1.2.1 -> 1.2.3
Date: Sat, 05 Jan 2019 00:39:20 +0000
Message-ID: <53425.c451610342@nixpkgs.nixlore.dev>
In-Reply-To: <53425@nixpkgs.nixlore.dev>
References: <53425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53425#issuecomment-451610342
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`MetadataURI` key in `fwupd/remotes.d/fwupd-tests.conf` points to wrong path (`out` output instead of `installedTests`) but fixing it will probably cause a cycle.
