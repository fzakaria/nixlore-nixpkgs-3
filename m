From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.urwid: 1.3.1 -> 2.0.1
Date: Tue, 20 Aug 2019 18:37:56 +0000
Message-ID: <67096.r277363464@nixpkgs.nixlore.dev>
In-Reply-To: <67096@nixpkgs.nixlore.dev>
References: <67096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67096#pullrequestreview-277363464
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 package broken on master)
diff LGTM

```
[26 built (1 failed)]
error: build of '/nix/store/i2dnj3513448k8ibh3nixzy519szcpsv-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67096
1 package failed to build:
python37Packages.python_openzwave

27 package were build:
alot khal mitmproxy python27Packages.bpython python27Packages.configshell python27Packages.pudb python27Packages.pycarddav python27Packages.upass python27Packages.urwid python27Packages.urwidtrees python37Packages.bpython python37Packages.configshell python37Packages.homeassistant-pyozw python37Packages.pudb python37Packages.upass python37Packages.urwid python37Packages.urwidtrees s-tui salut_a_toi speedometer targetcli todoman topydo turses urlscan wicd wikicurses
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
