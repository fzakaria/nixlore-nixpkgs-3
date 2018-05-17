From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix/tryton update
Date: Thu, 17 May 2018 09:40:21 +0000
Message-ID: <40606.c389808209@nixpkgs.nixlore.dev>
In-Reply-To: <40606@nixpkgs.nixlore.dev>
References: <40606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40606#issuecomment-389808209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40606&attempt_id=d9e1ae4e-d3ff-4dd8-93a4-75cf79e64a21)

Attempted: python2.pkgs.goocalendar, python2.pkgs.cdecimal

Partial log (click to expand)
```
reading manifest template 'MANIFEST.in'
writing manifest file 'GooCalendar.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/kkgh5y129v6jmbjfpb1i21r5f7mvxddc-python2.7-GooCalendar-0.3
/nix/store/qavqwqknbhln5lpdfsqqfz7abp2g0hyn-python2.7-cdecimal-2.3
```
