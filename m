From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/kubernetes: Fix kubernetes tests apiserver address
Date: Tue, 12 Jun 2018 09:45:36 +0000
Message-ID: <41882.c396531540@nixpkgs.nixlore.dev>
In-Reply-To: <41882@nixpkgs.nixlore.dev>
References: <41882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41882#issuecomment-396531540
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can never remember how to trigger these on ofborg, but both of these pass locally now:

```
nix-build nixos/tests/kubernetes/default.nix -A rbac
nix-build nixos/tests/kubernetes/default.nix -A dns
```
