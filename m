From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 8.9.2-0 -> 8.9.3-8
Date: Tue, 12 Apr 2016 02:20:18 +0000
Message-ID: <14607.c208666139@nixpkgs.nixlore.dev>
In-Reply-To: <14607@nixpkgs.nixlore.dev>
References: <14607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14607#issuecomment-208666139
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following packages failed to build with nox-review, but are also failing to build on master:

```
sage
asymptote
python27Packages.sqlalchemy_imageattach
synfigstudio
pythonmagick
k3d
mgba
```
