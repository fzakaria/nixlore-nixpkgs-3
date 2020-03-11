From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Wed, 11 Mar 2020 04:26:46 +0000
Message-ID: <75827.c597437987@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-597437987
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @eadwu -- I've added your patch as well as @acairncross ' suggestion that PyTorch respect nix's core count.

I noticed that python3 is failing but the delta made it seem like this was a configuration issue. How do I get access to the reports? (Python 2 should be disabled, by the way).
