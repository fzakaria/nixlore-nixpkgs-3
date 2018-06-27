From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Upstream PLIST handling
Date: Wed, 27 Jun 2018 22:02:27 +0000
Message-ID: <42669.r132620971@nixpkgs.nixlore.dev>
In-Reply-To: <42669@nixpkgs.nixlore.dev>
References: <42669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669#pullrequestreview-132620971
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That’s all I have on reading through the `generators.nix` code.

In general, the generator seems to have some duplication, so maybe it can be cleaned up a bit.

As for the indentation trick, that’s pretty smart, I once had the same problem and arrived at a different solution, that feels more combinator-like, but was a bit brittle: https://gitlab.techcultivation.org/sangha/sangha-deployment/blob/master/containers/helpers/write-script-argparse/build-script.nix#L97
(No criticism, just for the fun of the problem).
