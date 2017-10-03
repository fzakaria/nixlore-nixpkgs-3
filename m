From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.lockKernelModules hides(?) /boot device
Date: Tue, 03 Oct 2017 13:44:52 +0000
Message-ID: <29019.c333846414@nixpkgs.nixlore.dev>
In-Reply-To: <29019@nixpkgs.nixlore.dev>
References: <29019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29019#issuecomment-333846414
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anybody runs into issues with Docker (17.09-ce right now) with this:

```
boot.initrd.kernelModules = [
  "bridge"
  "br_netfilter"
  "nf_nat"
  "veth"
  "xt_conntrack"
  "xt_nat"
];
```
