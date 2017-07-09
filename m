From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] faker: 0.0.4 -> 0.7.17 (and related changes)
Date: Sun, 09 Jul 2017 16:31:48 +0000
Message-ID: <27106.c313930399@nixpkgs.nixlore.dev>
In-Reply-To: <27106@nixpkgs.nixlore.dev>
References: <27106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27106#issuecomment-313930399
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review` still fails for me though

```
Processing ./cli53-0.4.4-py2-none-any.whl
Processing ./dkimpy-0.6.2-py2-none-any.whl
Collecting argparse (from cli53==0.4.4)
  Could not find a version that satisfies the requirement argparse (from cli53==0.4.4) (from versions: )
No matching distribution found for argparse (from cli53==0.4.4)
Installing collected packages: dkimpy
builder for ‘/nix/store/vr5dn5g7v7y7239y65c7zjiyv11vvxgy-cli53-0.4.4.drv’ failed with exit code 1
error: build of ‘/nix/store/vr5dn5g7v7y7239y65c7zjiyv11vvxgy-cli53-0.4.4.drv’ failed
The invocation of "nix-build -A python27Packages.ansible_2_1 -A electrum -A python36Packages.dns -A python27Packages.ansible2 -A python27Packages.FormEncode -A python36Packages.faker -A cli53 -A blink -A python27Packages.python-etcd -A python36Packages.python-etcd -A ntfy -A mailman -A ansible -A python27Packages.ukpostcodeparser -A dkimpy -A python27Packages.sipsimple -A python27Packages.ansible_2_2 -A kargo -A python36Packages.ansible_2_1 -A python36Packages.sqlobject -A python36Packages.FormEncode -A python27Packages.email_validator -A python27Packages.ntfy -A python36Packages.ansible_2_2 -A python27Packages.dkimpy -A hash-slinger -A electrum-dash -A python36Packages.email_validator -A python27Packages.ansible -A python36Packages.sleekxmpp -A python36Packages.dkimpy -A python27Packages.faker -A python27Packages.sqlobject -A python36Packages.ntfy -A errbot -A python36Packages.ansible -A python27Packages.ansible_2_3 -A electrum-ltc -A python27Packages.dns -A dd-agent -A python36Packages.ukpostcodeparser -A python27Packages.sleekxmpp /home/nequi/dev/nixpkgs" failed
```
