From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] removed clang-unwrapped in vimPlugins.youcompleteme
Date: Wed, 10 Jun 2015 15:33:05 +0000
Message-ID: <8270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8270
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this failed with clang-unwrapped on darwin

```
impure path
`/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk'
used in link
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8270
base-commit: e8dea0c5c20ffe107adad49fec5083c86b91167c
