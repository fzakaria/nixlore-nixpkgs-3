From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.nipype: fix build
Date: Sat, 31 Mar 2018 18:59:44 +0000
Message-ID: <37952.c377715431@nixpkgs.nixlore.dev>
In-Reply-To: <37952@nixpkgs.nixlore.dev>
References: <37952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37952#issuecomment-377715431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37952&attempt_id=83af4725-9364-4965-a686-abeeb4ea5de2)

Attempted: python2.pkgs.nipype, python3.pkgs.nipype

Partial log (click to expand)
```
  /tmp/nix-build-python3.6-nipype-1.0.1.drv-0/nipype-1.0.1/nipype/workflows/dmri/fsl/tbss.py:550: UserWarning: NO FSL found
    warn('NO FSL found')


-- Docs: http://doc.pytest.org/en/latest/warnings.html

====== 2720 passed, 230 skipped, 7 xfailed, 20 warnings in 240.03 seconds ======

/nix/store/qvaisgyvfsrmnp6k5h3l4fs106kqf1xx-python2.7-nipype-1.0.1
/nix/store/lr57r3542ws3c057g42v3aq2fj8a9g96-python3.6-nipype-1.0.1
```
