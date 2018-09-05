From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.nipype: Futures is python 2 only. Also fix building.
Date: Wed, 05 Sep 2018 23:15:22 +0000
Message-ID: <46125.c418911359@nixpkgs.nixlore.dev>
In-Reply-To: <46125@nixpkgs.nixlore.dev>
References: <46125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46125#issuecomment-418911359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46125&attempt_id=03271c28-e42b-4e09-b4ef-195f1849b0fd)

Attempted: python.pkgs.nipype, python3.pkgs.nipype

Partial log (click to expand)
```
    warn('NO FSL found')

workflows/dmri/fsl/artifacts.py::nipype.workflows.dmri.fsl.artifacts.all_fmb_pipeline
  /build/nipype-1.1.2/nipype/interfaces/fsl/preprocess.py:1887: UserWarning: This has not been fully tested. Please report any failures.
    warn('This has not been fully tested. Please report any failures.')

-- Docs: https://docs.pytest.org/en/latest/warnings.html
===== 2732 passed, 233 skipped, 7 xfailed, 20 warnings in 1420.94 seconds ======
/nix/store/5daf1mdmgp8gdsvw3pmagqq9rz01z9mm-python2.7-nipype-1.1.2
/nix/store/aa344sb04hxfv0xqmphi2nlhnvy1p2jd-python3.6-nipype-1.1.2
```
