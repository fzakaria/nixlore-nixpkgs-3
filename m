From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Structured maintainers
Date: Thu, 16 Nov 2017 12:30:00 +0000
Message-ID: <31739.c344908972@nixpkgs.nixlore.dev>
In-Reply-To: <31739@nixpkgs.nixlore.dev>
References: <31739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31739#issuecomment-344908972
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems overly complicated to me. Why do we need that all that funky `_structuredMaintainers` and `...` business? I would just change `lib/maintainers.nix` to return a attrset of attrsets.
