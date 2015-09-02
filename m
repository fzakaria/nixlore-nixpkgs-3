From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxc and taskwarrior use deprecated 'have' command from bash-completion package
Date: Wed, 02 Sep 2015 19:17:45 +0000
Message-ID: <9616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9616
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

whenever starting a new bash instance, I get the following grep help text:

```
Aufruf: grep [OPTION]... MUSTER [DATEI]...
„grep --help“ liefert weitere Informationen.
```

which translates to:

```
Usage: grep [OPTION]... PATTERN [FILE]...
Try 'grep --help' for more information.
```

My rc scripts do not contain the related call to `grep`, I confirmed this by re-`source`-ing my init scripts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9616
