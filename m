From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.python-jenkins: propagate setuptools
Date: Thu, 10 Oct 2019 15:24:16 +0000
Message-ID: <70915.c540639341@nixpkgs.nixlore.dev>
In-Reply-To: <70915@nixpkgs.nixlore.dev>
References: <70915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70915#issuecomment-540639341
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pasting the traceback for reference
```
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/59g0pxx8pdrl52rllcwdqrm25qcc585z-result/lib/python3.7/site-packages/jenkins/__init__.py", line 67, in <module>
    from jenkins import plugins
  File "/nix/store/59g0pxx8pdrl52rllcwdqrm25qcc585z-result/lib/python3.7/site-packages/jenkins/plugins.py", line 45, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
