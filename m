From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-58 -> 7.0.8-66
Date: Tue, 01 Oct 2019 15:23:53 +0000
Message-ID: <69590.r295690224@nixpkgs.nixlore.dev>
In-Reply-To: <69590@nixpkgs.nixlore.dev>
References: <69590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69590#pullrequestreview-295690224
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
builds on darwin and linux
executables still seem to work

```
[15 built, 5 copied (73.1 MiB), 28.5 MiB DL]
https://github.com/NixOS/nixpkgs/pull/69590
11 package were build:
imagemagick7 imagemagick7Big imagemagick7_light paperless python27Packages.SQLAlchemy-ImageAttach python27Packages.Wand python37Packages.SQLAlchemy-ImageAttach python37Packages.Wand vapoursynth vapoursynth-editor vapoursynth-mvtools
```
we should probably make the naming more consistent.... `imagemagick7 imagemagick7Big imagemagick7_light` s a little weird, i think Big should be _full... or something else.

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
