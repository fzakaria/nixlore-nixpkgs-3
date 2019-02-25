From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Mon, 25 Feb 2019 02:22:05 +0000
Message-ID: <56227.c466849428@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466849428
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO we should not be adding more undiscoverable, ad hoc and slow configuration mechanisms to Nixpkgs. Rather we should improve the Nix language to have support for discoverable configuration options (e.g. along the lines of https://gist.github.com/edolstra/29ce9d8ea399b703a7023073b0dbc00d).
