From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MythTV 29.1 -> 30.0
Date: Sat, 26 Oct 2019 01:22:07 +0000
Message-ID: <71002.r307503475@nixpkgs.nixlore.dev>
In-Reply-To: <71002@nixpkgs.nixlore.dev>
References: <71002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71002#pullrequestreview-307503475
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some of these are not launching right, applying the changes should fix this, IIRC

```
nix-shell:/home/jon/.cache/nix-review/pr-71002]$ ./results/mythtv/bin/mythwelcome
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
