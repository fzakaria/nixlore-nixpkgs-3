From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.pullImage` fails to pull image when behind corporate proxy
Date: Wed, 20 Sep 2017 17:03:04 +0000
Message-ID: <29271.c330916518@nixpkgs.nixlore.dev>
In-Reply-To: <29271@nixpkgs.nixlore.dev>
References: <29271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29271#issuecomment-330916518
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo it fails with the following trace:

```
these derivations will be built:
  /nix/store/nrpcz4nik4gzal6rd8rw6bcfmrh5ch3g-docker-image-alpine-3.3.tar.drv
these paths will be fetched (3.27 MiB download, 13.72 MiB unpacked):
  /nix/store/ahcgvijqx4qr0ilr82pmla4qj1f6na4v-ostree-2017.9
  /nix/store/aj3208ld6sizy2djbzmxmxd21pf92c3f-gpgme-1.9.0
  /nix/store/c4v0x041vlil4qjgh34d96n9xp87vibm-skopeo-0.1.22-bin
  /nix/store/f11cnrn28g06fvifmbdw3yvi1jifcxyf-paxctl-0.9
  /nix/store/kzgi9k0869m95wcqrgmm3r362a4sln07-stdenv
  /nix/store/xy2lw4card1wml5s5s6qv1fx7gm702ib-patchelf-0.9
error: some outputs of ‘/nix/store/nrpcz4nik4gzal6rd8rw6bcfmrh5ch3g-docker-image-alpine-3.3.tar.drv’ are not valid, so checking is not possible
```

Will open a new issue.
