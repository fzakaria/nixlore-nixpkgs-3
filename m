From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gdm: 2.28.2 -> 2.28.3
Date: Fri, 17 Aug 2018 07:47:46 +0000
Message-ID: <45207.c413786443@nixpkgs.nixlore.dev>
In-Reply-To: <45207@nixpkgs.nixlore.dev>
References: <45207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45207#issuecomment-413786443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45207&attempt_id=48d49fb2-834a-415e-8c0b-ec3fd472886e)

Attempted: gnome3.gdm

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3/lib  /nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3/libexec  /nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3/bin  /nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3/sbin
patching script interpreter paths in /nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3
/nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3/etc/gdm/PostSession/Default: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3/etc/gdm/PreSession/Default: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3/etc/gdm/PostLogin/Default.sample: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3/etc/gdm/Init/Default: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3/etc/gdm/Xsession: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3...
moving /nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3/sbin/* to /nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3/bin
/nix/store/rlkymi5b6ivqs8q59xmbmc4rrjvs3v7w-gdm-3.28.3
```
