From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make cabal install fail
Date: Sat, 25 Oct 2014 21:22:33 +0000
Message-ID: <4666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4666
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People try that and don't understand why it doesn't work. I don't blame them, as one can't directly see it shouldn't work. (AFAIK it shouldn't work.)

As @joelteon suggested, we could just patch it to print a big fat warning and fail if `cabal install` is used. And we could document haskell development in official nixpkgs docs, BTW.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4666
