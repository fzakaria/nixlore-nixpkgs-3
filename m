From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppzmq: 4.5.0 -> 4.6.0
Date: Wed, 22 Jan 2020 09:02:34 +0000
Message-ID: <78072.r346428941@nixpkgs.nixlore.dev>
In-Reply-To: <78072@nixpkgs.nixlore.dev>
References: <78072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78072#pullrequestreview-346428941
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

failures are broken on master
```
[4 built (1 failed)]
error: build of '/nix/store/b0amiri00drz43dgikcr1ys8yny3fpzw-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/78072
10 package marked as broken and skipped:
gazebo gazebo-headless gazeboSimulator.gazebo6 gazeboSimulator.gazebo6-headless gazeboSimulator.gazebo7 gazeboSimulator.gazebo7-headless ignition.transport ignition.transport0 ignition.transport1 irods-icommands

2 package failed to build:
libsForQt5.libopenshot openshot-qt

5 package built:
aeon cppzmq irods monero monero-gui
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
