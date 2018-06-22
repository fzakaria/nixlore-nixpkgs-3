From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpbm: update to 10.82.01
Date: Fri, 22 Jun 2018 19:09:57 +0000
Message-ID: <42390.c399550845@nixpkgs.nixlore.dev>
In-Reply-To: <42390@nixpkgs.nixlore.dev>
References: <42390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42390#issuecomment-399550845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42390&attempt_id=de685f27-4dde-4cc3-925b-e9280b419ce5)

Attempted: netpbm

Partial log (click to expand)
```
/nix/store/i5711ixrnipr464mfswzpplw0zlwa958-netpbm-10.82.01/bin/ppmfade: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/i5711ixrnipr464mfswzpplw0zlwa958-netpbm-10.82.01/bin/pnmflip: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/i5711ixrnipr464mfswzpplw0zlwa958-netpbm-10.82.01/bin/pnmtoplainpnm: interpreter directive changed from " /bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/i5711ixrnipr464mfswzpplw0zlwa958-netpbm-10.82.01/bin/anytopnm: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/i5711ixrnipr464mfswzpplw0zlwa958-netpbm-10.82.01/bin/pcdovtoppm: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/i5711ixrnipr464mfswzpplw0zlwa958-netpbm-10.82.01/bin/hpcdtoppm: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/i5711ixrnipr464mfswzpplw0zlwa958-netpbm-10.82.01/bin/pbmtox10bm: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/i5711ixrnipr464mfswzpplw0zlwa958-netpbm-10.82.01/bin/manweb: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/ffzbcnc5yc57sqzkznfb5f9dixqvkxkv-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/i5711ixrnipr464mfswzpplw0zlwa958-netpbm-10.82.01...
/nix/store/i5711ixrnipr464mfswzpplw0zlwa958-netpbm-10.82.01
```
