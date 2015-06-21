From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing "ruby" does not provide "bundler", but the helptext says so.
Date: Sun, 21 Jun 2015 13:10:52 +0000
Message-ID: <8445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8445
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ bundler help
The program ‘bundler’ is currently not installed. You can install it by typing:
  nix-env -i ruby
```

This is wrong. When installing "ruby" (I actually have ruby installed) bundler is not available. When installing "bundler", it is:

```
nix-env -iA pkgs.bundler
bundler help # brings up manpage
```

I'm not sure whether this should be reported here or elsewhere, though.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8445
