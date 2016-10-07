From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: deprecation, warnRenamed, release constants
Date: Fri, 07 Oct 2016 08:12:41 +0000
Message-ID: <19315.c252179387@nixpkgs.nixlore.dev>
In-Reply-To: <19315@nixpkgs.nixlore.dev>
References: <19315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19315#issuecomment-252179387
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been tried before, but the problem is that it makes `nix-env -qa` print out lots of warnings (because it evaluates deprecated attributes).
