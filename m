From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texLive: xelatex should depend on lmodern fonts
Date: Mon, 29 Sep 2014 23:56:58 +0000
Message-ID: <4324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4324
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered this error: https://tex.stackexchange.com/questions/652/xetex-not-working-on-ubuntu-10-04
I don't have time to dig deeper into this now, but it looks like lmodern fonts are needed for xelatex's fontspec to work. I've triggered this bug with just

```
\documentclass{article}

\usepackage{polyglossia}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4324
