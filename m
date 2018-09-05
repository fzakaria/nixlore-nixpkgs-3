From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.nipype: Futures is python 2 only. Also fix building.
Date: Wed, 05 Sep 2018 22:56:00 +0000
Message-ID: <46125.c418907748@nixpkgs.nixlore.dev>
In-Reply-To: <46125@nixpkgs.nixlore.dev>
References: <46125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46125#issuecomment-418907748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46125&attempt_id=b287442d-fd1c-4fe6-808e-e7c93128871d)

Attempted: python.pkgs.nipype, python3.pkgs.nipype

Partial log (click to expand)
```
    warn('NO FSL found')

workflows/dmri/fsl/tbss.py::nipype.workflows.dmri.fsl.tbss.create_tbss_2_reg
  /build/nipype-1.1.2/nipype/workflows/dmri/fsl/tbss.py:143: UserWarning: NO FSL found
    warn('NO FSL found')

-- Docs: https://docs.pytest.org/en/latest/warnings.html
====== 2732 passed, 233 skipped, 7 xfailed, 21 warnings in 160.41 seconds ======
/nix/store/8gcwflrvpsyvb5y5wrzrqkq1dwdvy01b-python2.7-nipype-1.1.2
/nix/store/gmpswgsg8kljc7z0phhzk209586g8yqy-python3.6-nipype-1.1.2
```
