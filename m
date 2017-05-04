From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watson: init at 1.4.0
Date: Thu, 04 May 2017 19:53:33 +0000
Message-ID: <25296.c299291241@nixpkgs.nixlore.dev>
In-Reply-To: <25296@nixpkgs.nixlore.dev>
References: <25296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25296#issuecomment-299291241
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `$ nox-review pr 25296` and got
```
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('setuptools_scm')
builder for ‘/nix/store/9yigrmspk0cdrmj6n6hhxsr7n099g090-python2.7-pytest-mock-1.6.0.drv’ failed with exit code 1
error: build of ‘/nix/store/9yigrmspk0cdrmj6n6hhxsr7n099g090-python2.7-pytest-mock-1.6.0.drv’ failed
```
