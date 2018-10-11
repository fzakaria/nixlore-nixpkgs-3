From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httping: add libintl to buildInputs on Darwin
Date: Thu, 11 Oct 2018 13:22:55 +0000
Message-ID: <48188.c428953221@nixpkgs.nixlore.dev>
In-Reply-To: <48188@nixpkgs.nixlore.dev>
References: <48188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48188#issuecomment-428953221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48188&attempt_id=84ddca95-b8bd-49b5-85a0-0fa4bc274440)

Attempted: httping

Partial log (click to expand)
```
mkdir -p /nix/store/w41j06jr6cmk7fp59jqi4l6l4azcn1xd-httping-2.5//share/locale/nl/LC_MESSAGES
cp nl.mo /nix/store/w41j06jr6cmk7fp59jqi4l6l4azcn1xd-httping-2.5//share/locale/nl/LC_MESSAGES/httping.mo
mkdir -p /nix/store/w41j06jr6cmk7fp59jqi4l6l4azcn1xd-httping-2.5//share/locale/ru/LC_MESSAGES
cp ru.mo /nix/store/w41j06jr6cmk7fp59jqi4l6l4azcn1xd-httping-2.5//share/locale/ru/LC_MESSAGES/httping.mo
post-installation fixup
gzipping man pages under /nix/store/w41j06jr6cmk7fp59jqi4l6l4azcn1xd-httping-2.5/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w41j06jr6cmk7fp59jqi4l6l4azcn1xd-httping-2.5/bin
patching script interpreter paths in /nix/store/w41j06jr6cmk7fp59jqi4l6l4azcn1xd-httping-2.5
/nix/store/w41j06jr6cmk7fp59jqi4l6l4azcn1xd-httping-2.5
```
