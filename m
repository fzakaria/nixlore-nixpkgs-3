From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imbalanced-learn: 0.3.2 -> 0.3.3, fix build
Date: Sun, 01 Apr 2018 00:13:45 +0000
Message-ID: <38245.c377732810@nixpkgs.nixlore.dev>
In-Reply-To: <38245@nixpkgs.nixlore.dev>
References: <38245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38245#issuecomment-377732810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38245&attempt_id=dba72ea5-acfc-489e-b8b8-13490749acd6)

Attempted: python27Packages.imbalanced-learn, python36Packages.imbalanced-learn

Partial log (click to expand)
```

doc/under_sampling.rst::under_sampling.rst

  /nix/store/ifvjl87nlarvhrmn5s2qdh3jq0s9z7x5-python3.6-imbalanced-learn-0.3.3/lib/python3.6/site-packages/imblearn/under_sampling/prototype_selection/one_sided_selection.py:197: DeprecationWarning: in the future out of bounds indices will raise an error instead of being ignored by `numpy.delete`.
    idx_maj_extracted = np.delete(idx_maj, idx_maj_sample, axis=0)

-- Docs: http://doc.pytest.org/en/latest/warnings.html
===================== 5 passed, 1 warnings in 7.05 seconds =====================
/nix/store/4id6w8iblacbl9cg6w8fbc3mw22ghzwh-python2.7-imbalanced-learn-0.3.3
/nix/store/ifvjl87nlarvhrmn5s2qdh3jq0s9z7x5-python3.6-imbalanced-learn-0.3.3
```
