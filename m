From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.virtualboxGuest.enable obsolete warning after updated in config
Date: Wed, 02 Sep 2015 00:49:15 +0000
Message-ID: <9600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9600
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am building nixos against the latest head

```
4fecf15 master syncthing: Fix top-level expression
```

and I get this warning message when running my Makefile command in my configuration https://github.com/ryantm/nixfiles

```
`services.virtualboxGuest.enable' is used. It was renamed to `virtualisation.virtualbox.guest.enable'.
```

It seems like it warns you about the obsolete option even after you've removed it from your configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9600
