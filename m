From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: 9.2.1 -> 9.2.2
Date: Tue, 20 Nov 2018 03:32:42 +0000
Message-ID: <50822.c440125576@nixpkgs.nixlore.dev>
In-Reply-To: <50822@nixpkgs.nixlore.dev>
References: <50822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50822#issuecomment-440125576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50822&attempt_id=0f8d8a68-4336-409f-b309-0e65a47fc51f)

Attempted: bacula

Partial log (click to expand)
```
/nix/store/10ln05vs0ncpivshxsmjnxp0alr0wv4n-bacula-9.2.2/etc/bacula-ctl-dir: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/10ln05vs0ncpivshxsmjnxp0alr0wv4n-bacula-9.2.2/etc/tapealert: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/10ln05vs0ncpivshxsmjnxp0alr0wv4n-bacula-9.2.2/etc/bacula_config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/10ln05vs0ncpivshxsmjnxp0alr0wv4n-bacula-9.2.2/etc/bacula: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/10ln05vs0ncpivshxsmjnxp0alr0wv4n-bacula-9.2.2/etc/bconsole: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/10ln05vs0ncpivshxsmjnxp0alr0wv4n-bacula-9.2.2/sbin/btraceback: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/10ln05vs0ncpivshxsmjnxp0alr0wv4n-bacula-9.2.2/sbin/bacula: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/10ln05vs0ncpivshxsmjnxp0alr0wv4n-bacula-9.2.2...
moving /nix/store/10ln05vs0ncpivshxsmjnxp0alr0wv4n-bacula-9.2.2/sbin/* to /nix/store/10ln05vs0ncpivshxsmjnxp0alr0wv4n-bacula-9.2.2/bin
/nix/store/10ln05vs0ncpivshxsmjnxp0alr0wv4n-bacula-9.2.2
```
