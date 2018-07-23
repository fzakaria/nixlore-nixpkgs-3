From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vulnix 1.7: build broken on master due to pyyaml bump
Date: Mon, 23 Jul 2018 07:20:30 +0000
Message-ID: <43999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43999
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The builder stops with the following error:
```
builder for '/nix/store/q84cn93skgzp2kxry9hj0d45v5hqgc0s-vulnix-1.7.drv' failed with exit code 1; last 10 log lines:
  Processing ./vulnix-1.7-py3-none-any.whl
  Requirement already satisfied: lxml>=4 in /nix/store/0hz6jk9ndzix33by64sac2j3zgp842cy-python3.6-lxml-4.2.1/lib/python3.6/site-packages (from vulnix==1.7) (4.2.1)
  Requirement already satisfied: requests>=2.18 in /nix/store/b3ywykr1x2g2p88x4y1hdrpp5xp1zcyq-python3.6-requests-2.19.1/lib/python3.6/site-packages (from vulnix==1.7) (2.19.1)
  Requirement already satisfied: click>=6.7 in /nix/store/qjl23vy2d6adsw5igzsrgd3prmwcx2in-python3.6-click-6.7/lib/python3.6/site-packages (from vulnix==1.7) (6.7)
  Requirement already satisfied: ZODB>=5.4 in /nix/store/gvi6n8by04wzzflccw6i2p2dvp94mjp6-python3.6-ZODB-5.4.0/lib/python3.6/site-packages (from vulnix==1.7) (5.4.0)
  Requirement already satisfied: colorama>=0.3 in /nix/store/kkcx6wkw99rmpd8bk3z3arinznnwajjp-python3.6-colorama-0.3.9/lib/python3.6/site-packages (from vulnix==1.7) (0.3.9)
  Requirement already satisfied: toml>=0.9 in /nix/store/91pgm7szkfq69rb0mx9rdw52csc7mr4c-python3.6-toml-0.9.4/lib/python3.6/site-packages (from vulnix==1.7) (0.9.4)
  Collecting pyyaml==3.12 (from vulnix==1.7)
    Could not find a version that satisfies the requirement pyyaml==3.12 (from vulnix==1.7) (from versions: )
  No matching distribution found for pyyaml==3.12 (from vulnix==1.7)
```

### Steps to reproduce



## Technical details

ping @ckauhaus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43999
