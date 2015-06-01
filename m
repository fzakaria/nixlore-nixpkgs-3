From: "EPashkin" <EPashkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default consoleFont don't show UTF-8 characters
Date: Mon, 01 Jun 2015 05:14:19 +0000
Message-ID: <8107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8107
X-GitHub-Login: EPashkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On new installation of nixos, i18n.defaultFont defaults to lat9w-16
but it seems don't support UTF-8
so this command shows ? near nixos-help instead of ‘ and ’

```
less /etc/nixos/configuration.nix
```

Same for result for nixos-rebuild and others.

How to fix it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8107
