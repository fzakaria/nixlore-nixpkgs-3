From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freeswitch: init
Date: Thu, 16 Jan 2020 15:34:50 +0000
Message-ID: <76821.r344001903@nixpkgs.nixlore.dev>
In-Reply-To: <76821@nixpkgs.nixlore.dev>
References: <76821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76821#pullrequestreview-344001903
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ah wait, just saw something when rendering the manual. Turns out a few more `literalExamples` are needed for them to render nicely. I believe `literalExample` should be used in `defaultText` and `example` when the value represents a Nix value and not a string.
