From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-adfs: 1.21.2 -> 1.24.3
Date: Wed, 01 Apr 2020 08:41:42 +0000
Message-ID: <83931.r385377691@nixpkgs.nixlore.dev>
In-Reply-To: <83931@nixpkgs.nixlore.dev>
References: <83931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83931#pullrequestreview-385377691
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ aws-adfs
Traceback (most recent call last):
  File "/nix/store/6gbp7gcf29wdlx15x51pnc9sz8z7hj3g-python3.7-aws-adfs-1.24.3/bin/.aws-adfs-wrapped", line 6, in <module>
    from aws_adfs.commands import cli
  File "/nix/store/qp19kfd0pim5avjc8hnqmnicnd2d84zh-python3.8-aws-adfs-1.24.3/lib/python3.8/site-packages/aws_adfs/commands.py", line 9, in <module>
    from . import login
  File "/nix/store/qp19kfd0pim5avjc8hnqmnicnd2d84zh-python3.8-aws-adfs-1.24.3/lib/python3.8/site-packages/aws_adfs/login.py", line 12, in <module>
    from . import authenticator
  File "/nix/store/qp19kfd0pim5avjc8hnqmnicnd2d84zh-python3.8-aws-adfs-1.24.3/lib/python3.8/site-packages/aws_adfs/authenticator.py", line 2, in <module>
    import lxml.etree as ET
ModuleNotFoundError: No module named 'lxml.etree'
```
