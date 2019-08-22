From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: enable systemd cgroup accounting by default
Date: Thu, 22 Aug 2019 15:11:27 +0000
Message-ID: <66984.c523948427@nixpkgs.nixlore.dev>
In-Reply-To: <66984@nixpkgs.nixlore.dev>
References: <66984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66984#issuecomment-523948427
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli looks like you have added this test section as well?

```machine: must succeed: sysctl net.core.default_qdisc | grep -q "fq_codel"
machine# sysctl: cannot stat /proc/sys/net/core/default_qdisc: No such file or directory
machine: exit status 1```
