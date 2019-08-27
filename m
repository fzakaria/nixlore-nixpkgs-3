From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: add TimeoutStartSec option
Date: Tue, 27 Aug 2019 23:47:41 +0000
Message-ID: <65661.c525525867@nixpkgs.nixlore.dev>
In-Reply-To: <65661@nixpkgs.nixlore.dev>
References: <65661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65661#issuecomment-525525867
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh actually, while running `nix-build nixos/release.nix -A tests.containers-imperative.x86_64-linux`:
```
machine# [   61.148540] systemd[1]: /nix/store/ar6287z36akl2m2a9mdvan37ad17scjh-unit-container-.service/container@.service:31:
  Failed to parse TimeoutStartSec= parameter, ignoring:
```

You should probably make the dummy be valid too
