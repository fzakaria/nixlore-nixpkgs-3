From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests-unixsocket: init at 0.1.5
Date: Thu, 22 Feb 2018 10:07:06 +0000
Message-ID: <35056.c367631207@nixpkgs.nixlore.dev>
In-Reply-To: <35056@nixpkgs.nixlore.dev>
References: <35056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35056#issuecomment-367631207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35056&attempt_id=22db653a-2a5f-44db-813d-c80a28df6f7b)

Partial log (click to expand)
```
    return self.obtain(req, installer)
  File "/nix/store/l6w82h1y7jh6di2h5sxgr8m7rdjykki7-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/pkg_resources/__init__.py", line 1158, in obtain
    return installer(requirement)
  File "/nix/store/l6w82h1y7jh6di2h5sxgr8m7rdjykki7-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/setuptools/dist.py", line 528, in fetch_build_egg
    return cmd.easy_install(req)
  File "/nix/store/l6w82h1y7jh6di2h5sxgr8m7rdjykki7-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/setuptools/command/easy_install.py", line 667, in easy_install
    raise DistutilsError(msg)
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('pbr')
builder for ‘/nix/store/c2ncbgwjldvrrjdxx8bq1bbdf8yxzfg8-python3.6-requests-unixsocket-0.1.5.drv’ failed with exit code 1
error: build of ‘/nix/store/c2ncbgwjldvrrjdxx8bq1bbdf8yxzfg8-python3.6-requests-unixsocket-0.1.5.drv’, ‘/nix/store/f6mkarsan382g02cyf6dl3zd2qiz32kg-python2.7-requests-unixsocket-0.1.5.drv’ failed
```
