From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc in rustStable is outdated
Date: Tue, 05 Jan 2016 13:42:22 +0000
Message-ID: <12157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12157
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in `nix-repl`:

```
nix-repl> pkgs.rustStable.rustc.version
"1.4.0"
```

though stable is `1.5.0` at the moment. I'd update myself, but I cannot find the appropriate place where the `rustc` package is located.

I'm on:

```
nixos-version
16.03pre73316.93d8671 (Emu)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12157
