From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup: Process dependencies before dependents
Date: Wed, 12 Mar 2025 05:54:06 +0000
Message-ID: <31414.c2716597936@nixpkgs.nixlore.dev>
In-Reply-To: <31414@nixpkgs.nixlore.dev>
References: <31414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31414#issuecomment-2716597936
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is, I'm not sure what the offsets are for the wrapper and scripts relative to the consumers.

I think the offsets can stay the same? Or at least if

- the old PR moved things to propagated deps
- `master` had recategorized which type of dep

Do "propagated" per the PR, and the offset per `master`.
