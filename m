From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: add explicit option to enable (remote) sudo
Date: Wed, 23 Oct 2019 21:23:19 +0000
Message-ID: <71849.c545642508@nixpkgs.nixlore.dev>
In-Reply-To: <71849@nixpkgs.nixlore.dev>
References: <71849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71849#issuecomment-545642508
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to run sudo on both build host and target host? Should not the target host suffice?
