From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.2.4 -> 3.2.5
Date: Mon, 29 Jan 2018 03:34:26 +0000
Message-ID: <34369.r92085591@nixpkgs.nixlore.dev>
In-Reply-To: <34369@nixpkgs.nixlore.dev>
References: <34369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34369#pullrequestreview-92085591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34369)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/c1r3y40by4wn7ymjmlrc1mlinm72kqcf-postfix-3.2.5/libexec  /nix/store/c1r3y40by4wn7ymjmlrc1mlinm72kqcf-postfix-3.2.5/bin  /nix/store/c1r3y40by4wn7ymjmlrc1mlinm72kqcf-postfix-3.2.5/sbin
patching script interpreter paths in /nix/store/c1r3y40by4wn7ymjmlrc1mlinm72kqcf-postfix-3.2.5
/nix/store/c1r3y40by4wn7ymjmlrc1mlinm72kqcf-postfix-3.2.5/libexec/postfix/.postfix-script-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/c1r3y40by4wn7ymjmlrc1mlinm72kqcf-postfix-3.2.5/libexec/postfix/.post-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/c1r3y40by4wn7ymjmlrc1mlinm72kqcf-postfix-3.2.5/libexec/postfix/postmulti-script: interpreter directive changed from " /bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/c1r3y40by4wn7ymjmlrc1mlinm72kqcf-postfix-3.2.5/libexec/postfix/postfix-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/c1r3y40by4wn7ymjmlrc1mlinm72kqcf-postfix-3.2.5/libexec/postfix/postfix-tls-script: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/c1r3y40by4wn7ymjmlrc1mlinm72kqcf-postfix-3.2.5...
moving /nix/store/c1r3y40by4wn7ymjmlrc1mlinm72kqcf-postfix-3.2.5/sbin/* to /nix/store/c1r3y40by4wn7ymjmlrc1mlinm72kqcf-postfix-3.2.5/bin
/nix/store/c1r3y40by4wn7ymjmlrc1mlinm72kqcf-postfix-3.2.5
```
