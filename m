From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyznap: 1.2.1 -> 1.4.3
Date: Fri, 04 Oct 2019 22:05:55 +0000
Message-ID: <69909.c538575145@nixpkgs.nixlore.dev>
In-Reply-To: <69909@nixpkgs.nixlore.dev>
References: <69909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69909#issuecomment-538575145
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this error with nix-review and running pyznap
```
Traceback (most recent call last):
  File "/nix/store/ynbf2755nzv43y3k0g54achmny4wx32c-pyznap-1.4.3/bin/.pyznap-wrapped", line 7, in <module>
    from pyznap.main import main
  File "/nix/store/ynbf2755nzv43y3k0g54achmny4wx32c-pyznap-1.4.3/lib/python3.7/site-packages/pyznap/main.py", line 18, in <module>
    from .utils import read_config, create_config
  File "/nix/store/ynbf2755nzv43y3k0g54achmny4wx32c-pyznap-1.4.3/lib/python3.7/site-packages/pyznap/utils.py", line 21, in <module>
    from pkg_resources import resource_string
ModuleNotFoundError: No module named 'pkg_resources'
```
