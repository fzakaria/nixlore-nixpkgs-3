From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibcLocales equivalent on OSX
Date: Wed, 18 Nov 2015 16:43:51 +0000
Message-ID: <11125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11125
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an equivalent to glibcLocales on OSX?

When using GHC inside a pure nix-shell I get:
`Warning: unable to set locale to UTF-8 encoding; GHC may fail with 'invalid character'`
and on Ubuntu adding glibcLocales in the buildInputs made that go away.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11125
