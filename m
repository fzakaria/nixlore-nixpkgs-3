From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.mermaid-cli: init 8.4.8
Date: Tue, 29 Sep 2020 20:41:39 +0000
Message-ID: <87766.c700974595@nixpkgs.nixlore.dev>
In-Reply-To: <87766@nixpkgs.nixlore.dev>
References: <87766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87766#issuecomment-700974595
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since May I've been building directly from the pull request with `fetchWithConfig "https://github.com/NixOS/nixpkgs/archive/pull/87766/head.tar.gz";`. It takes some luck to get fast merges in nixpkgs, and with `node-packages.{json, nix}` being changed with every node package, new merge conflicts pop up quickly.
