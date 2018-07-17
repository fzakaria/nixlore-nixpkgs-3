From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: either fix or disable tests
Date: Tue, 17 Jul 2018 17:34:26 +0000
Message-ID: <43624.c405664102@nixpkgs.nixlore.dev>
In-Reply-To: <43624@nixpkgs.nixlore.dev>
References: <43624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43624#issuecomment-405664102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43624&attempt_id=51b31718-791a-48b3-98af-410334922bff)

Attempted: git, gvfs, ilmbase, librdf, mdds, neon, neon_0_29, ruby

Partial log (click to expand)
```
/nix/store/27skg4pnz8vq9i3dcmjsmgqn9733785v-gvfs-1.36.2/bin/gvfs-mount: interpreter directive changed from "/bin/sh" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/27skg4pnz8vq9i3dcmjsmgqn9733785v-gvfs-1.36.2...
/nix/store/mqz02x7z7gv1sgdpd09sn9w06pixdp32-git-2.18.0
/nix/store/27skg4pnz8vq9i3dcmjsmgqn9733785v-gvfs-1.36.2
/nix/store/15irnmg9jdpaw37bkxzr2v148m5f5ywr-ilmbase-2.2.1
/nix/store/wnjqr2gh7gmmvky3iissrjpmc923va7q-liblrdf-0.5.0
/nix/store/r2nb5g87zjwrswks5y4db27jh939r90n-mdds-1.3.1
/nix/store/fjdgp1s1ddlhpmf22w5gfdq6spmyxm21-neon-0.30.2
/nix/store/wqv8j71kszsghv9y87lxx5yyj0354b3i-neon-0.29.6
/nix/store/bvmgfs0sk8xqpv3442pfyligj1vz1na6-ruby-2.4.4
```
