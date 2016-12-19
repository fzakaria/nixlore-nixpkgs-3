From: "spy-tech" <spy-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lies on https://nixos.org/nixpkgs/download.html
Date: Mon, 19 Dec 2016 14:40:14 +0000
Message-ID: <21284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21284
X-GitHub-Login: spy-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/nixpkgs/download.html states:

```
Note: if you are a NixOS user, you already have Nixpkgs. You can update your copy of Nixpkgs to the latest version by running nixos-checkout.
```

I observe:
```
nixos-checkout
nixos-checkout: command not found
```

I expected: 

At the very least that nixos-checkout was found and executed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21284
