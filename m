From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cython fails to build on current master
Date: Tue, 19 Jun 2018 20:33:05 +0000
Message-ID: <42181.c398535699@nixpkgs.nixlore.dev>
In-Reply-To: <42181@nixpkgs.nixlore.dev>
References: <42181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42181#issuecomment-398535699
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error blocks a `nixos-unstable` channel update because it prevents `nixos.tests.gnome3` from building: https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents.
