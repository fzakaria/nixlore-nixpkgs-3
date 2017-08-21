From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove collection-json from dont-distribute-packages
Date: Mon, 21 Aug 2017 10:36:54 +0000
Message-ID: <28383.c323709914@nixpkgs.nixlore.dev>
In-Reply-To: <28383@nixpkgs.nixlore.dev>
References: <28383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28383#issuecomment-323709914
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks evaluation because there is no maintainer called `alunduil` defined in `lib/maintainers.nix`.
