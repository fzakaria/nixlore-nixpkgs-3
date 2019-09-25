From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gajim: add missing setuptools dependency
Date: Wed, 25 Sep 2019 02:26:42 +0000
Message-ID: <69366.r292799949@nixpkgs.nixlore.dev>
In-Reply-To: <69366@nixpkgs.nixlore.dev>
References: <69366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69366#pullrequestreview-292799949
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executables seem to work
leaf package

only criticism is that all of the commands seem to be double wrapped:
```
$ la ./results/gajim/bin/
..gajim-history-manager-wrapped-wrapped  .gajim-history-manager-wrapped  gajim
..gajim-remote-wrapped-wrapped           .gajim-remote-wrapped           gajim-history-manager
..gajim-wrapped-wrapped                  .gajim-wrapped                  gajim-remote
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
