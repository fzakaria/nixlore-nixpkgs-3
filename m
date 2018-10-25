From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Backport breakpointHook [18.09]
Date: Thu, 25 Oct 2018 13:27:00 +0000
Message-ID: <49099.c433050242@nixpkgs.nixlore.dev>
In-Reply-To: <49099@nixpkgs.nixlore.dev>
References: <49099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49099#issuecomment-433050242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49099&attempt_id=448b4709-9478-42a2-898d-e9f11a2b8b1e)

Attempted: breakpointHook

The following builds were skipped because they don't evaluate on aarch64-linux: cntr

Partial log (click to expand)
```
copying path '/nix/store/ck0x3a6c5g3764cdsrds5h4bgy0xmfyp-coreutils-8.29' from 'https://cache.nixos.org'...
copying path '/nix/store/6bjfc900zpkn6mxxhbh7y4dcnrnnfdk2-gnutar-1.30' from 'https://cache.nixos.org'...
copying path '/nix/store/v3qg6ra48fyc06jcw04ma0q4kixl452i-bzip2-1.0.6.0.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/591702m05jkg4b0qigqbx8rnxfzzsvbf-gnugrep-3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/62gd6xxj27mm48pkpg5w9jx06fvqq86c-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/rwy3kl2wc4d397w4pmd8iyxm9ysyspcp-diffutils-3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/lisaqi3a0cd2ixvpzb2wbz4a32hpzb6g-findutils-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1186vdl1vwrvpmihrwjq4sil1k37fana-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/imf65gxhn1m3v23b7gbf7rvf8wmnyvxc-hook.drv'...
/nix/store/4m5q3ckqpc8h4vjxzsvkym1plp29v81d-hook
```
