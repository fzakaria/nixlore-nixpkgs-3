From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: lens doctests take forever
Date: Sat, 27 Jun 2015 09:57:33 +0000
Message-ID: <8522.c116000420@nixpkgs.nixlore.dev>
In-Reply-To: <8522@nixpkgs.nixlore.dev>
References: <8522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8522#issuecomment-116000420
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that's necessarily true. Doctests execute a wide range of checks that go well beyond checking the consistency of the documentaion, i.e. it's possible to state QuickCheck invariants in documentation, etc.
