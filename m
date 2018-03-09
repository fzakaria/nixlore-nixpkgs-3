From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.7.2 -> 27.8.0
Date: Fri, 09 Mar 2018 16:08:48 +0000
Message-ID: <36656.c371857266@nixpkgs.nixlore.dev>
In-Reply-To: <36656@nixpkgs.nixlore.dev>
References: <36656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36656#issuecomment-371857266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36656&attempt_id=1d7c7ab6-761d-4e37-81f6-6654024f23f1)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/vqardwl9d7s3wdgapj4ybzrgpw5w3671-palemoon-27.8.0
/nix/store/vqardwl9d7s3wdgapj4ybzrgpw5w3671-palemoon-27.8.0/lib/palemoon-27.8.0/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/vqardwl9d7s3wdgapj4ybzrgpw5w3671-palemoon-27.8.0/lib/palemoon-devel-27.8.0/sdk/bin/typelib.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/vqardwl9d7s3wdgapj4ybzrgpw5w3671-palemoon-27.8.0/lib/palemoon-devel-27.8.0/sdk/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/vqardwl9d7s3wdgapj4ybzrgpw5w3671-palemoon-27.8.0/lib/palemoon-devel-27.8.0/sdk/bin/header.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/vqardwl9d7s3wdgapj4ybzrgpw5w3671-palemoon-27.8.0/lib/palemoon-devel-27.8.0/sdk/bin/xpidl.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/vqardwl9d7s3wdgapj4ybzrgpw5w3671-palemoon-27.8.0/lib/palemoon-devel-27.8.0/sdk/bin/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/vqardwl9d7s3wdgapj4ybzrgpw5w3671-palemoon-27.8.0/lib/palemoon-devel-27.8.0/sdk/bin/xpt.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-palemoon-27.8.0.drv-0 in /nix/store/vqardwl9d7s3wdgapj4ybzrgpw5w3671-palemoon-27.8.0...
/nix/store/vqardwl9d7s3wdgapj4ybzrgpw5w3671-palemoon-27.8.0
```
