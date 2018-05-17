From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debianutils: 4.8.4 -> 4.8.6
Date: Thu, 17 May 2018 15:17:01 +0000
Message-ID: <40678.c389903418@nixpkgs.nixlore.dev>
In-Reply-To: <40678@nixpkgs.nixlore.dev>
References: <40678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40678#issuecomment-389903418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40678&attempt_id=cb5a769b-d179-4c22-be2f-155ce6f06629)

Attempted: debianutils

Partial log (click to expand)
```
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s9p31za5nzm0is7b67qyk7znpilz9myh-debianutils-4.8.6/bin  /nix/store/s9p31za5nzm0is7b67qyk7znpilz9myh-debianutils-4.8.6/sbin
patching script interpreter paths in /nix/store/s9p31za5nzm0is7b67qyk7znpilz9myh-debianutils-4.8.6
/nix/store/s9p31za5nzm0is7b67qyk7znpilz9myh-debianutils-4.8.6/bin/savelog: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/s9p31za5nzm0is7b67qyk7znpilz9myh-debianutils-4.8.6/bin/which: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/s9p31za5nzm0is7b67qyk7znpilz9myh-debianutils-4.8.6/sbin/add-shell: interpreter directive changed from "/bin/sh -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh -e"
/nix/store/s9p31za5nzm0is7b67qyk7znpilz9myh-debianutils-4.8.6/sbin/installkernel: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/s9p31za5nzm0is7b67qyk7znpilz9myh-debianutils-4.8.6/sbin/remove-shell: interpreter directive changed from "/bin/sh -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh -e"
moving /nix/store/s9p31za5nzm0is7b67qyk7znpilz9myh-debianutils-4.8.6/sbin/* to /nix/store/s9p31za5nzm0is7b67qyk7znpilz9myh-debianutils-4.8.6/bin
/nix/store/s9p31za5nzm0is7b67qyk7znpilz9myh-debianutils-4.8.6
```
