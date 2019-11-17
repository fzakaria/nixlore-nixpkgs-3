From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add DHCPServer test
Date: Sun, 17 Nov 2019 13:16:26 +0000
Message-ID: <73505.r318019727@nixpkgs.nixlore.dev>
In-Reply-To: <73505@nixpkgs.nixlore.dev>
References: <73505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73505#pullrequestreview-318019727
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, there were some problems with `useNetworkd` in nixos vm tests, due to some assumptions in the testing infrastructure. @fpletz, @arianvp, can you take a look?
