From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Fri, 23 Mar 2018 13:45:33 +0000
Message-ID: <36978.c375669350@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-375669350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36978&attempt_id=702603c9-93c7-433f-bf30-4b18b0886089)

Attempted: checkpolicy, libselinux, libsemanage, libsepol, policycoreutils, selinux-python, selinux-sandbox, setools

Partial log (click to expand)
```
moving /nix/store/1wh7qmmwzgmqs0vsg8yzbnbd36gbxrag-selinux-sandbox-2.7/sbin/* to /nix/store/1wh7qmmwzgmqs0vsg8yzbnbd36gbxrag-selinux-sandbox-2.7/bin
wrapping `/nix/store/1wh7qmmwzgmqs0vsg8yzbnbd36gbxrag-selinux-sandbox-2.7/bin/sandbox'...
/nix/store/3igiz2cgimbqhc2fzka0p8crv8qlmqnv-checkpolicy-2.7
/nix/store/5gl66m6kgrpyy8i80fmbyqvsfxvj9phg-libselinux-2.7
/nix/store/0jn58hb0k4zc3jnd79pj20nbng0910jf-libsemanage-2.7
/nix/store/6ri8425ij5f1bjmhr0wx722dhml1ir78-libsepol-2.7
/nix/store/n6lb7r5yxccgdq9z7wvp3v8pzbj3kv8w-policycoreutils-2.7
/nix/store/5hhzhs1z8dl2h09sm018ygvyg8nn7433-selinux-python-2.7
/nix/store/1wh7qmmwzgmqs0vsg8yzbnbd36gbxrag-selinux-sandbox-2.7
/nix/store/74vmcgkg3vk8siz7f58qp5bz9lyjwibp-setools-2017-11-10
```
