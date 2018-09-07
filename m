From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Deprecate top-level `{build,host,target}Platform` for 18.09
Date: Fri, 07 Sep 2018 10:45:57 +0000
Message-ID: <46146.c419401332@nixpkgs.nixlore.dev>
In-Reply-To: <46146@nixpkgs.nixlore.dev>
References: <46146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46146#issuecomment-419401332
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also very confusing to casual users. :laughing: 

```
❯ nix-env -u
trace: WARNING: top-level `buildPlatform` is deprecated since 18.09. Please use `stdenv.buildPlatform`.
trace: WARNING: top-level `hostPlatform` is deprecated since 18.09. Please use `stdenv.hostPlatform`.
trace: WARNING: top-level `targetPlatform` is deprecated since 18.09. Please use `stdenv.targetPlatform`.
```
