From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: overall update
Date: Mon, 12 Jan 2015 20:17:52 +0000
Message-ID: <5727.c69638023@nixpkgs.nixlore.dev>
In-Reply-To: <5727@nixpkgs.nixlore.dev>
References: <5727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5727#issuecomment-69638023
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch does not evaluate properly. The `default.nix` file configures extra properties for may builds that after this update no longer exist in `cran-packages.nix`. As it is, we cannot merge this.
