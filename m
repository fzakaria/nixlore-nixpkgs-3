From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick7: 7.0.8-34 -> 7.0.8-46
Date: Wed, 22 May 2019 12:46:17 +0000
Message-ID: <61836.c494786847@nixpkgs.nixlore.dev>
In-Reply-To: <61836@nixpkgs.nixlore.dev>
References: <61836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61836#issuecomment-494786847
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-review pr 61836` [1](https://github.com/Mic92/nix-review)

  10 package were build:
- imagemagick7
  - imagemagick7Big
  - imagemagick7_light
  - paperless
  - python27Packages.SQLAlchemy-ImageAttach
  - python27Packages.Wand
  - python37Packages.SQLAlchemy-ImageAttach
  - python37Packages.Wand
  - vapoursynth
  - vapoursynth-mvtools

---
But it seems `imagetragick.patch` (for CVE-2016-3714 and CVE-2016-3717) is unnecessary since v7.0.1-1
