From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rtv: 1.14.1 -> 1.15.1
Date: Wed, 26 Apr 2017 08:00:21 +0000
Message-ID: <25207.c297279103@nixpkgs.nixlore.dev>
In-Reply-To: <25207@nixpkgs.nixlore.dev>
References: <25207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25207#issuecomment-297279103
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm. I fixed what you told me (pushing in a few sec), but it still fails:

```
running install tests
running test
Searching for pytest-httpbin
Reading https://pypi.python.org/simple/pytest-httpbin/
Download error on https://pypi.python.org/simple/pytest-httpbin/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't find index page for 'pytest-httpbin' (maybe misspelled?)
Scanning index of all packages (this may take a while)
Reading https://pypi.python.org/simple/
Download error on https://pypi.python.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for pytest-httpbin
error: Could not find suitable distribution for Requirement.parse('pytest-httpbin')
builder for ‘/nix/store/y79m6lxf9gcb5cnrj96mpjmjs084a9c0-python2.7-vcrpy-1.10.5.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/r184lp74si70fnj7anybl0fpq7q35mq3-rtv-1.15.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/r184lp74si70fnj7anybl0fpq7q35mq3-rtv-1.15.1.drv’ failed
```
