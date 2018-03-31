From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imbalanced-learn: 0.3.2 -> 0.3.3, fix build
Date: Sat, 31 Mar 2018 20:40:01 +0000
Message-ID: <38245.c377721937@nixpkgs.nixlore.dev>
In-Reply-To: <38245@nixpkgs.nixlore.dev>
References: <38245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38245#issuecomment-377721937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38245&attempt_id=3671f781-896e-46d2-b57f-962d2e064a3d)

Attempted: python27Packages.imbalanced-learn, python36Packages.imbalanced-learn

Partial log (click to expand)
```

=============================== warnings summary ===============================
doc/under_sampling.rst::under_sampling.rst
  /nix/store/kahw886ikcv543r4h4xrdg6lz2mcbpx3-python2.7-imbalanced-learn-0.3.3/lib/python2.7/site-packages/imblearn/under_sampling/prototype_selection/one_sided_selection.py:197: DeprecationWarning: in the future out of bounds indices will raise an error instead of being ignored by `numpy.delete`.
    idx_maj_extracted = np.delete(idx_maj, idx_maj_sample, axis=0)

-- Docs: http://doc.pytest.org/en/latest/warnings.html
===================== 5 passed, 1 warnings in 5.47 seconds =====================
/nix/store/kahw886ikcv543r4h4xrdg6lz2mcbpx3-python2.7-imbalanced-learn-0.3.3
/nix/store/4lr79rcx4vnpv1fkwglm8d1sdzcy69f1-python3.6-imbalanced-learn-0.3.3
```
