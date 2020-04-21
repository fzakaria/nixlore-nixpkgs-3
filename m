From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.qiskit: 0.17.0 -> 0.18.2
Date: Tue, 21 Apr 2020 12:41:43 +0000
Message-ID: <84943.c617154731@nixpkgs.nixlore.dev>
In-Reply-To: <84943@nixpkgs.nixlore.dev>
References: <84943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84943#issuecomment-617154731
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh ``scipy`` build is failing (#85637) due to #83888 (#85636 will resolve).
When branch is checked out locally (rebased on commit prior to #83888 merge), it builds fine.

Relevant section from borg log:
```
numpy.distutils.system_info.NotFoundError: No lapack/blas resources found.
builder for '/nix/store/k55al0ykln7iszalhv6qm8fsjjasvgif-python3.8-scipy-1.4.1.drv' failed with exit code 1
```
