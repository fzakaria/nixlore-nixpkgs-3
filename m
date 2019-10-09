From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: fixing hydra build
Date: Wed, 09 Oct 2019 20:45:46 +0000
Message-ID: <70882.c540187166@nixpkgs.nixlore.dev>
In-Reply-To: <70882@nixpkgs.nixlore.dev>
References: <70882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70882#issuecomment-540187166
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can just remove `separateDebugInfo` from this package, no need for a `debugVersion` function argument. People who want debug symbols can use `.overrideDerivation` or whatever.
