From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/recursiveUpdateUntil: fix code to match documentation
Date: Mon, 09 Jul 2018 09:57:04 +0000
Message-ID: <41604.c403425884@nixpkgs.nixlore.dev>
In-Reply-To: <41604@nixpkgs.nixlore.dev>
References: <41604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41604#issuecomment-403425884
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tbh that wouldn’t have happened if the original author spared five minutes to add the example to the library tests. :disappointed: 

I’m in favour of changing this function to match its documentation, because I don’t think we really need to be bug compatible in this case.

@bluescreen303 can you add a section to the release note file in `nixos/doc/manual/release-notes/rl-1809.xml`?
I’d like to see the example as a test in `lib/tests/misc.nix` as well.
