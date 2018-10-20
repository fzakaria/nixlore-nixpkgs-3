From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: 1.6.63 -> 1.6.65
Date: Sat, 20 Oct 2018 14:22:31 +0000
Message-ID: <48386.r166751004@nixpkgs.nixlore.dev>
In-Reply-To: <48386@nixpkgs.nixlore.dev>
References: <48386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48386#pullrequestreview-166751004
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Blender still compiles

```shell
Result in /[...]/nox-review-yl5jjdz6
total 0
lrwxrwxrwx 1 zzzz users 57 20 oct.  16:11 result -> /nix/store/hix29wcxbn4wir96bivqv6kqmnaghgz6-blender-2.79b
lrwxrwxrwx 1 zzzz users 62 20 oct.  16:11 result-2 -> /nix/store/nvnn85kw2s5njcfn6sac0yh33lzvfw8f-opencollada-1.6.65

$ /nix/store/hix29wcxbn4wir96bivqv6kqmnaghgz6-blender-2.79b/bin/blender --version
Blender 2.79 (sub 0)
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
