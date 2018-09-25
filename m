From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc*: fix libgomp (OpenMP) to work w/musl, don't build DSO using initial-exec
Date: Tue, 25 Sep 2018 05:27:38 +0000
Message-ID: <47309.c424211621@nixpkgs.nixlore.dev>
In-Reply-To: <47309@nixpkgs.nixlore.dev>
References: <47309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47309#issuecomment-424211621
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: yep cython "still" works with these fixes--as it should :).

If you use allvm.cachix.org, path is: `/nix/store/48m09z9lqhhiamx1l33gg2fmxl7cq3lm-python2.7-Cython-0.28.3` --which is what you should get building 'pkgsMusl.pythonPackages.cython' with this PR :).

Anyway hopefully will be on a proper nixpkgs branch soon!
