From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Major update of various JetBrains IDEs
Date: Sat, 31 Mar 2018 23:17:47 +0000
Message-ID: <38229.c377730305@nixpkgs.nixlore.dev>
In-Reply-To: <38229@nixpkgs.nixlore.dev>
References: <38229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38229#issuecomment-377730305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38229&attempt_id=380c085b-e360-4cc5-a6df-77a88f505995)

Attempted: jetbrains.idea-community, jetbrains.pycharm-community

The following builds were skipped because they don't evaluate on x86_64-linux: jetbrains.clion, jetbrains.goland, jetbrains.idea-ultimate, jetbrains.phpstorm, jetbrains.pycharm-professional, jetbrains.webstorm

Partial log (click to expand)
```
shrinking /nix/store/z7k3i7pwmdx3zl66zjkbffmrfph2bf0q-idea-community-2018.1/idea-community-2018.1/jre64/bin/rmid
shrinking /nix/store/z7k3i7pwmdx3zl66zjkbffmrfph2bf0q-idea-community-2018.1/idea-community-2018.1/jre64/bin/rmiregistry
shrinking /nix/store/z7k3i7pwmdx3zl66zjkbffmrfph2bf0q-idea-community-2018.1/idea-community-2018.1/jre64/bin/servertool
shrinking /nix/store/z7k3i7pwmdx3zl66zjkbffmrfph2bf0q-idea-community-2018.1/idea-community-2018.1/jre64/bin/tnameserv
shrinking /nix/store/z7k3i7pwmdx3zl66zjkbffmrfph2bf0q-idea-community-2018.1/idea-community-2018.1/jre64/bin/unpack200
shrinking /nix/store/z7k3i7pwmdx3zl66zjkbffmrfph2bf0q-idea-community-2018.1/libexec/idea-community-2018.1/fsnotifier
shrinking /nix/store/z7k3i7pwmdx3zl66zjkbffmrfph2bf0q-idea-community-2018.1/libexec/idea-community-2018.1/fsnotifier-arm
shrinking /nix/store/z7k3i7pwmdx3zl66zjkbffmrfph2bf0q-idea-community-2018.1/libexec/idea-community-2018.1/fsnotifier64
/nix/store/z7k3i7pwmdx3zl66zjkbffmrfph2bf0q-idea-community-2018.1
/nix/store/w6lvsyz95b0ps3s0jrdxk10l6p7hmxhg-pycharm-community-2018.1
```
