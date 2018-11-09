From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_wrapper: 1.1.3 -> 1.1.5
Date: Fri, 09 Nov 2018 15:26:40 +0000
Message-ID: <50023.c437393592@nixpkgs.nixlore.dev>
In-Reply-To: <50023@nixpkgs.nixlore.dev>
References: <50023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50023#issuecomment-437393592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50023&attempt_id=d10b4351-be9e-40c0-9062-9a8e6a407797)

Attempted: autofs5, sssd

Partial log (click to expand)
```
shrinking /nix/store/r1anrp3awhyb17pgk8b91r5fyzb353jd-autofs-5.1.4/lib/autofs/mount_afs.so
shrinking /nix/store/r1anrp3awhyb17pgk8b91r5fyzb353jd-autofs-5.1.4/lib/autofs/lookup_multi.so
shrinking /nix/store/r1anrp3awhyb17pgk8b91r5fyzb353jd-autofs-5.1.4/lib/autofs/lookup_file.so
shrinking /nix/store/r1anrp3awhyb17pgk8b91r5fyzb353jd-autofs-5.1.4/lib/autofs/lookup_ldap.so
gzipping man pages under /nix/store/r1anrp3awhyb17pgk8b91r5fyzb353jd-autofs-5.1.4/share/man/
patching script interpreter paths in /nix/store/r1anrp3awhyb17pgk8b91r5fyzb353jd-autofs-5.1.4
checking for references to /build in /nix/store/r1anrp3awhyb17pgk8b91r5fyzb353jd-autofs-5.1.4...
moving /nix/store/r1anrp3awhyb17pgk8b91r5fyzb353jd-autofs-5.1.4/sbin/* to /nix/store/r1anrp3awhyb17pgk8b91r5fyzb353jd-autofs-5.1.4/bin
/nix/store/r1anrp3awhyb17pgk8b91r5fyzb353jd-autofs-5.1.4
/nix/store/xzcvwhv46svb747hvaakl3ws6rfdn87v-sssd-1.16.2
```
