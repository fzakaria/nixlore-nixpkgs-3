From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] j2cli: fix missing dependency on setuptools
Date: Thu, 02 Apr 2020 19:54:32 +0000
Message-ID: <84128.c608070647@nixpkgs.nixlore.dev>
In-Reply-To: <84128@nixpkgs.nixlore.dev>
References: <84128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84128#issuecomment-608070647
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~> j2
Traceback (most recent call last):
  File "/nix/store/d3p2fg0gx5m97jsylk6qyiga2rglmsam-python2.7-j2cli-0.3.10/bin/.j2-wrapped", line 6, in <module>
    from j2cli import main
  File "/nix/store/d3p2fg0gx5m97jsylk6qyiga2rglmsam-python2.7-j2cli-0.3.10/lib/python2.7/site-packages/j2cli/__init__.py", line 4, in <module>
    import pkg_resources
ImportError: No module named pkg_resources
Exception: j2 exited with 1
[tty], line 1: j2
```
