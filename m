From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing dependency for haskell-aeson-ghc7.8.3-0.7.0.4-shared: scientific package
Date: Thu, 29 Jan 2015 22:27:23 +0000
Message-ID: <6062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6062
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When installing haskell-aeson-ghc7.8.3-0.7.0.4-shared

```
Configuring aeson-0.7.0.4...
Setup: At least the following dependencies are missing:
scientific ==0.2.*
```

Adding haskell-scientific-ghc7.8.3-0.2.0.2 to the install list fixes the error

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6062
