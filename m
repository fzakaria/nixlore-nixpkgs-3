From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] niftyreg: init at 1.3.9; niftyseg: init at 1.0.0
Date: Thu, 15 Nov 2018 22:49:41 +0000
Message-ID: <50434.c439218930@nixpkgs.nixlore.dev>
In-Reply-To: <50434@nixpkgs.nixlore.dev>
References: <50434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50434#issuecomment-439218930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50434&attempt_id=d74ff36e-d1d5-43f2-9d7b-cf6ddb1ef021)

The following builds were skipped because they don't evaluate on aarch64-linux: NiftyReg, NiftySeg

Partial log (click to expand)
```
Cannot nix-instantiate `NiftyReg' because:
error: attribute 'NiftyReg' in selection path 'NiftyReg' not found

Cannot nix-instantiate `NiftySeg' because:
error: attribute 'NiftySeg' in selection path 'NiftySeg' not found

```
