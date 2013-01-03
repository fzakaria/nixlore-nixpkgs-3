From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python build time dependencies should not be included in the sys.path at run time
Date: Thu, 03 Jan 2013 21:00:23 +0000
Message-ID: <210.c11860574@nixpkgs.nixlore.dev>
In-Reply-To: <210@nixpkgs.nixlore.dev>
References: <210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210#issuecomment-11860574
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cat /nix/store/bnsk2a7i99x783nfdbwih5ykaifi7llb-python-nose-1.2.1/lib/python2.7/site-packages/python-nose-1.2.1-nix-python-build-inputs.pth
/nix/store/nph98gpr2xj255f5vz20y3lgb4cmvra4-python-coverage-3.5.3/lib/python2.7/site-packages
```
