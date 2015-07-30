From: "jkakar" <jkakar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elixir-1.0.5 doesn't work on OS X
Date: Thu, 30 Jul 2015 03:55:26 +0000
Message-ID: <9050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9050
X-GitHub-Login: jkakar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using Nix 1.9 on OS X 10.10.4 (Yosemite) with the `elixir-1.0.5` package.  It installs without issues, but when I try to use the `mix` tool I get this error:

```
$ mix
/Users/jkakar/.nix-profile/bin/mix: line 3: Mix.start: command not found
/Users/jkakar/.nix-profile/bin/mix: line 4: Mix.CLI.main: command not found
```

I'm using the unstable channel:

```
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9050
