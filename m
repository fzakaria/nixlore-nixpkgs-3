From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Mon, 01 Oct 2018 02:52:04 +0000
Message-ID: <45960.c425776774@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-425776774
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, last times I wanted to generate a report there weren't good evals to check. Now there is:

 * https://gist.github.com/d5d5b4915c4dc9cf126323188f3d48ad

It looks like a chunk of the new failures on aarch64 would be fixed with #47564.

@vcunat any blockers for a release you think? I don't have anything in mind, since staging was merged and the last things I knew of were all on staging.

While not strictly ZHF related, [the blockers](https://github.com/NixOS/nixpkgs/issues?utf8=%E2%9C%93&q=is%3Aopen+label%3A%221.severity%3A+blocker%22+milestone%3A18.09+) don't seem to be severe enough to warrant blocking the release? Most are either older than this release cycle, or things that don't really block, but still would be great to finalize.
