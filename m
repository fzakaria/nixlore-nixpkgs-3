From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Fri, 23 Mar 2018 13:59:12 +0000
Message-ID: <36978.c375673585@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-375673585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36978&attempt_id=7af19346-d5c6-44e9-9a38-351b30748913)

Attempted: checkpolicy, libselinux, libsemanage, libsepol, policycoreutils, selinux-python, selinux-sandbox, setools

Partial log (click to expand)
```
moving /nix/store/mssq69yg4livphqx3ms1fqnyj6m8fman-selinux-sandbox-2.7/sbin/* to /nix/store/mssq69yg4livphqx3ms1fqnyj6m8fman-selinux-sandbox-2.7/bin
wrapping `/nix/store/mssq69yg4livphqx3ms1fqnyj6m8fman-selinux-sandbox-2.7/bin/sandbox'...
/nix/store/73ms89sm8kl67jf5fc5icrknmdby1n9r-checkpolicy-2.7
/nix/store/xrs3h0d8iby18mk0vr1wiiqmkrxnc9r3-libselinux-2.7
/nix/store/1prjv8gm5pydr2cpnhskq6738kccxnim-libsemanage-2.7
/nix/store/xvhmxmkx2jmis72nywgn5ha5qp20b8ba-libsepol-2.7
/nix/store/7749nh3bly19q38srw4yjv43wi2fw2am-policycoreutils-2.7
/nix/store/ajh6zd3l1w5vahl3hqhcbckakrrmb3rq-selinux-python-2.7
/nix/store/mssq69yg4livphqx3ms1fqnyj6m8fman-selinux-sandbox-2.7
/nix/store/61mk7sw3zbdd83sigax1qbdnik0zrbax-setools-2017-11-10
```
