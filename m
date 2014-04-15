From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Change aspell configure to use $out/lib/aspell
Date: Tue, 15 Apr 2014 18:40:13 +0000
Message-ID: <2282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2282
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is need so that the following comment will work:

```
  # Note: Users should define the `ASPELL_CONF' environment variable to
  # `dict-dir $HOME/.nix-profile/lib/aspell/' so that they can access
  # dictionaries installed in their profile.
```

And now I have Nix's `aspell` driving spelling in my Emacs!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2282
base-commit: a1af25033a248fc75fcff4ac7441676a61cde8a0
