From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox enable content sandbox
Date: Thu, 15 Nov 2018 21:32:44 +0000
Message-ID: <50428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50428
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Firefox's `common.nix` includes this.

Can we enable the sandbox now?

```
  configureFlags = [
    ...
    #"--enable-content-sandbox" # TODO: probably enable after 54     
    ...
  ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50428
