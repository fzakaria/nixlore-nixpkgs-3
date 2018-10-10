From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helm: build from source
Date: Wed, 10 Oct 2018 10:29:00 +0000
Message-ID: <48092.c428521237@nixpkgs.nixlore.dev>
In-Reply-To: <48092@nixpkgs.nixlore.dev>
References: <48092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48092#issuecomment-428521237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48092&attempt_id=2f3f21a4-2589-434a-86b0-b02703916b1c)

Attempted: helm

Partial log (click to expand)
```
these paths will be fetched (9.41 MiB download, 46.59 MiB unpacked):
  /nix/store/0q1n0w65pv0bvxv3pwjc5crp3d08ljq7-helm-0.9.0
  /nix/store/4w1fva01r7295085h2ba6wglvdpg5kyf-glu-9.0.0-dev
  /nix/store/x464qfk6ppyrjk99m0sfbpg65vxiwfzb-libGLU-combined
copying path '/nix/store/4w1fva01r7295085h2ba6wglvdpg5kyf-glu-9.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x464qfk6ppyrjk99m0sfbpg65vxiwfzb-libGLU-combined' from 'https://cache.nixos.org'...
copying path '/nix/store/0q1n0w65pv0bvxv3pwjc5crp3d08ljq7-helm-0.9.0' from 'https://cache.nixos.org'...
/nix/store/0q1n0w65pv0bvxv3pwjc5crp3d08ljq7-helm-0.9.0
```
