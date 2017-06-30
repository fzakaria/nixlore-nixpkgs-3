From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs Contributors Guide refers to unquoted variables
Date: Fri, 30 Jun 2017 13:49:53 +0000
Message-ID: <26951.c312272148@nixpkgs.nixlore.dev>
In-Reply-To: <26951@nixpkgs.nixlore.dev>
References: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951#issuecomment-312272148
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Also `+` (the use of package names such as `gtk+` can cause expensive globbing against the Nix store). I should have restricted store names to the POSIX portable set, but it's a bit too late for that...
