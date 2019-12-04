From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] minikube: 1.2.0 -> 1.6.2
Date: Wed, 04 Dec 2019 14:04:04 +0000
Message-ID: <66578.c561659294@nixpkgs.nixlore.dev>
In-Reply-To: <66578@nixpkgs.nixlore.dev>
References: <66578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66578#issuecomment-561659294
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AtkinsChang hum, interesting, I've got a different error that the CI : 

```
error: while evaluating 'callPackageWith' at /home/vincent/.cache/nix-review/pr-6657
8/nixpkgs/lib/customisation.nix:117:35, called from /home/vincent/.cache/nix-review$
pr-66578/nixpkgs/pkgs/top-level/all-packages.nix:18394:31:
while evaluating 'makeOverridable' at /home/vincent/.cache/nix-review/pr-66578/nixpk
gs/lib/customisation.nix:67:24, called from /home/vincent/.cache/nix-review/pr-66578
/nixpkgs/lib/customisation.nix:121:8:
anonymous function at /home/vincent/.cache/nix-review/pr-66578/nixpkgs/pkgs/applicat
ions/networking/cluster/docker-machine/xhyve.nix:1:1 called with unexpected argument
 'minikube', at /home/vincent/.cache/nix-review/pr-66578/nixpkgs/lib/customisation.n
ix:69:16
```
