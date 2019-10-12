From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tflint: 0.12.0 -> 0.12.1
Date: Sat, 12 Oct 2019 20:46:20 +0000
Message-ID: <71035.c541360183@nixpkgs.nixlore.dev>
In-Reply-To: <71035@nixpkgs.nixlore.dev>
References: <71035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71035#issuecomment-541360183
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails for me with the following issue:

```
tflint> installing
hash mismatch in fixed-output derivation '/nix/store/fk4ryzv2qbg6sxxy718vvbvz11hdvh0x-tflint-0.12.1-go-modules':
  wanted: sha256:0adxqx4v3vasfhkfmc5h3l4f6fsxi1xp9h5p2xbgrqc256ix7hv9
  got:    sha256:1k920ibxszm969z3bmbsaf9a28i49jhylpwcl52cifqkd6nx93k5
cannot build derivation '/nix/store/dk0kvqiwyra6nsmmzangfbzmnyanp622-tflint-0.12.1.drv': 1 dependencies couldn't be built
```
