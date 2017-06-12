From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] generators.toPretty and traceValSeqN
Date: Mon, 12 Jun 2017 17:31:30 +0000
Message-ID: <26433.c307859955@nixpkgs.nixlore.dev>
In-Reply-To: <26433@nixpkgs.nixlore.dev>
References: <26433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26433#issuecomment-307859955
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it would be better to do this in Nix itself (e.g. by extending `printValue()`) so that tools like `nix repl` could use it.
