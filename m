From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-ffmpeg-prebuilt: 0.114.2 -> 0.122.0
Date: Fri, 23 Oct 2026 06:33:06 +0000
Message-ID: <556091.c6358995663@nixpkgs.nixlore.dev>
In-Reply-To: <556091@nixpkgs.nixlore.dev>
References: <556091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556091#issuecomment-6358995663
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023063306.aqZw9a9sB0jBUdkGAfYbsADMEesZirsgpnjtjA7kxQc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556091`
Commit: [`6b47fe83a8cfd11aae091ccd202e14056ca16e7f`](https://github.com/NixOS/nixpkgs/commit/6b47fe83a8cfd11aae091ccd202e14056ca16e7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b47fe83a8cfd11aae091ccd202e14056ca16e7f..pull/556091/head))
Merge: [`f16542442448487fb99df5a86cabc720f931d501`](https://github.com/NixOS/nixpkgs/commit/f16542442448487fb99df5a86cabc720f931d501)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39911834447/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2vdj2kj0h3y1jm5j15s5y9444h9yrsi7-nwjs-ffmpeg-prebuilt-0.118.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nwjs-ffmpeg-prebuilt

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
