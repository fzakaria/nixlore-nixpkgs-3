From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-client: create symlinks for libmariadb
Date: Wed, 09 Oct 2019 20:26:42 +0000
Message-ID: <70879.c540177780@nixpkgs.nixlore.dev>
In-Reply-To: <70879@nixpkgs.nixlore.dev>
References: <70879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70879#issuecomment-540177780
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@callahad not cheked with libmysql?
```
New python executable in /run/user/1737/tmp.1CMUCsROyX/venv/bin/python2.7
Also creating executable in /run/user/1737/tmp.1CMUCsROyX/venv/bin/python
Installing setuptools, pip, wheel...
done.
DEPRECATION: Python 2.7 will reach the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 won't be maintained after that date. A future version of pip will drop support for Python 2.7.
Collecting mysqlclient
  Downloading https://files.pythonhosted.org/packages/4d/38/c5f8bac9c50f3042c8f05615f84206f77f03db79781db841898fde1bb284/mysqlclient-1.4.4.tar.gz (86kB)
     |████████████████████████████████| 92kB 6.1MB/s
Building wheels for collected packages: mysqlclient
  Building wheel for mysqlclient (setup.py) ... done
  Stored in directory: /run/user/1737/pip-ephem-wheel-cache-p1gBtB/wheels/a0/04/57/031b9b01df38999df7dc7f4ee998a98ecdbd2d781f73e3ffbf
Successfully built mysqlclient
Installing collected packages: mysqlclient
Successfully installed mysqlclient-1.4.4
WARNING: You are using pip version 19.1.1, however version 19.2.3 is available.
You should consider upgrading via the 'pip install --upgrade pip' command.
```

`nix-info -m`
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.4-hardened, NixOS, 20.03.git.b7a41e0 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(user): `"nixpkgs-20.03pre196329.e904777dc9b"`
 - channels(root): `"nixos-19.09pre191485.3104cb28673"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
