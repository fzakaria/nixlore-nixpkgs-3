From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Point nix at curl 7.59.0
Date: Mon, 04 Jun 2018 15:39:23 +0000
Message-ID: <41452.c394400551@nixpkgs.nixlore.dev>
In-Reply-To: <41452@nixpkgs.nixlore.dev>
References: <41452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41452#issuecomment-394400551
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `master` is already at 7.60.0. This would fix Nix while we investigate. The `curl` program works (https://github.com/NixOS/nixpkgs/issues/41312#issuecomment-393866291), and after a few tries I was not able to reproduce this with `curl` with varying command line flags.
