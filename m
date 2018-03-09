From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonfire: fix build
Date: Fri, 09 Mar 2018 11:26:57 +0000
Message-ID: <36628.c371787502@nixpkgs.nixlore.dev>
In-Reply-To: <36628@nixpkgs.nixlore.dev>
References: <36628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36628#issuecomment-371787502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36628&attempt_id=166ab1e7-77c4-4a5e-a3f4-f66619cb78ed)

Partial log (click to expand)
```

=============================== warnings summary ===============================
None
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
==================== 17 passed, 1 warnings in 4.22 seconds =====================
/nix/store/b0aiccyaw74crz9ibj2g22blw4r414pj-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/setuptools/dist.py:364: UserWarning: The version specified ('2017-01-19') is an invalid version, this may not work as expected with newer versions of setuptools, pip, and PyPI. Please see PEP 440 for more details.
  "details." % self.metadata.version
/nix/store/yy5q05wnlmqxd97csbmjmih32hz3fd4s-bonfire-unstable-2017-01-19
```
