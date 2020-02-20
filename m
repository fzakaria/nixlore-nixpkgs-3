From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] nixos/release-combined; migrate constituents list to strings
Date: Thu, 20 Feb 2020 12:48:32 +0000
Message-ID: <80454.c589004668@nixpkgs.nixlore.dev>
In-Reply-To: <80454@nixpkgs.nixlore.dev>
References: <80454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80454#issuecomment-589004668
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

`error: unexpected EOF reading a line` probably means one of the evaluator worker processes died with an OOM.
