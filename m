From: "manishjhawar" <manishjhawar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: check-meta.nix doesn't work with insecure packages
Date: Sun, 24 Nov 2019 18:13:03 +0000
Message-ID: <73737.c557913322@nixpkgs.nixlore.dev>
In-Reply-To: <73737@nixpkgs.nixlore.dev>
References: <73737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73737#issuecomment-557913322
X-GitHub-Login: manishjhawar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon this too while upgrading from 19.03 today. For me it was due to the `polipo` package.

Diabling the `nixpkgs.config.permittedInsecurePackages` resolved the issue for now.

#### Metadata

* system: `x86_64-linux`
* host os: `Linux 5.2.1, NixOS, 19.03.173624.b6cfdceb7f9`
* multi-user?: `yes`
* sandbox: `yes`
* version: `nix (Nix) 2.2.2`
* channels(root): `nixos-19.09.1320.4ad6f1404a8`
* channels(cheng): `""`
* nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
