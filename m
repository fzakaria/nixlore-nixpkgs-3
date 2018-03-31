From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.nipype: fix build
Date: Sat, 31 Mar 2018 18:57:45 +0000
Message-ID: <37952.c377715312@nixpkgs.nixlore.dev>
In-Reply-To: <37952@nixpkgs.nixlore.dev>
References: <37952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37952#issuecomment-377715312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37952&attempt_id=635f8092-f3f4-44f1-b86a-38d730b4b0ec)

Attempted: python2.pkgs.nipype, python3.pkgs.nipype

Partial log (click to expand)
```
    warn('NO FSL found')

workflows/dmri/fsl/tbss.py::nipype.workflows.dmri.fsl.tbss.create_tbss_non_FA
  /build/nipype-1.0.1/nipype/workflows/dmri/fsl/tbss.py:550: UserWarning: NO FSL found
    warn('NO FSL found')

-- Docs: http://doc.pytest.org/en/latest/warnings.html
====== 2718 passed, 232 skipped, 7 xfailed, 19 warnings in 533.59 seconds ======
/nix/store/vqw5n3kf2h56izjz22c6g6xxdybdpy9s-python2.7-nipype-1.0.1
/nix/store/miv9y05nkpz8526lan0zz83ak7wc8s2y-python3.6-nipype-1.0.1
```
