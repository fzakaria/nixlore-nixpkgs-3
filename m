From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: obfuscate stateVersion to discourage modification
Date: Sun, 23 Feb 2020 21:39:01 +0000
Message-ID: <80907.c590119307@nixpkgs.nixlore.dev>
In-Reply-To: <80907@nixpkgs.nixlore.dev>
References: <80907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80907#issuecomment-590119307
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get where you're coming from, and I've confused myself once on this front, and had the same thought; but after reading the docs and understanding what the state version actually is, it hasn't been a problem, and one nice thing about it is that if you're moving from state version 19.03 to 20.03 you know which release notes and changelogs to read  for changes at least ... and have a sense of how out of date you are.  It's possible the confusion from the obfuscation and complexity may be worse than the simple issue it resolves.

That said I don't have a super strong opinion one way or the other.
