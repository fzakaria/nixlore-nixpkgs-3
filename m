From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Use wrapGAppsHook always when on GTK
Date: Sat, 29 Oct 2016 06:17:58 +0000
Message-ID: <19731.c257074016@nixpkgs.nixlore.dev>
In-Reply-To: <19731@nixpkgs.nixlore.dev>
References: <19731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19731#issuecomment-257074016
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the impression that this patch triggers a lot of warning messages in the terminal:

```
Warning: arch-dependent data dir '/nix/store/cr388ab8l3lxxdixxbiwg0cc4nixhw84-emacs-25.1/libexec/emacs/25.1/x86_64-unknown-linux-gnu/': Not a directory
```

this seem harmless but are still annoying.
