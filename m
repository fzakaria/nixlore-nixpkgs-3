From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloud-utils: depends on sed being available as gnused
Date: Wed, 01 Nov 2017 20:08:04 +0000
Message-ID: <15736.c341225572@nixpkgs.nixlore.dev>
In-Reply-To: <15736@nixpkgs.nixlore.dev>
References: <15736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15736#issuecomment-341225572
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please reopen, this is still a problem in NixOS 17.09.

```
# growpart /dev/xvda 1
/nix/store/hw5ydc3i92q686sb3yr275qihdhx2m5j-cloud-utils-0.29/bin/.growpart-wrapped: line 257: gnused: command not found
FAILED: gnused failed on dump output
```
