From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tkinter: fix darwin build
Date: Fri, 16 Mar 2018 20:32:53 +0000
Message-ID: <37141.c373836846@nixpkgs.nixlore.dev>
In-Reply-To: <37141@nixpkgs.nixlore.dev>
References: <37141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37141#issuecomment-373836846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37141&attempt_id=29991fda-18e5-405c-89d1-a77b74f221a9)

Attempted: pythonPackages.tkinter

Partial log (click to expand)
```
these paths will be fetched (0.02 MiB download, 0.07 MiB unpacked):
  /nix/store/vj8f2kawq5jxw7kn3ss4w79kz9092kk7-python2.7-tkinter-2.7.14
fetching path ‘/nix/store/vj8f2kawq5jxw7kn3ss4w79kz9092kk7-python2.7-tkinter-2.7.14’...

*** Downloading ‘https://cache.nixos.org/nar/132l6xhi4l0rd1vvr5b9q48arqqd2xqg4hflbkbmln9p82c01460.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/vj8f2kawq5jxw7kn3ss4w79kz9092kk7-python2.7-tkinter-2.7.14’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 21848  100 21848    0     0  21848      0  0:00:01 --:--:--  0:00:01 42755

/nix/store/vj8f2kawq5jxw7kn3ss4w79kz9092kk7-python2.7-tkinter-2.7.14
```
