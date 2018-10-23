From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Tue, 23 Oct 2018 18:02:23 +0000
Message-ID: <48829.c432355529@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#issuecomment-432355529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48829&attempt_id=48d499c0-43a2-41b6-8c5c-8a22b661b4ef)

Attempted: sway, sway-beta

Partial log (click to expand)
```
shrinking /nix/store/0qh5946zvhs2hrv6wn50d8wys842bs2j-sway-1.0-beta.1/bin/swaybar
shrinking /nix/store/0qh5946zvhs2hrv6wn50d8wys842bs2j-sway-1.0-beta.1/bin/swaymsg
shrinking /nix/store/0qh5946zvhs2hrv6wn50d8wys842bs2j-sway-1.0-beta.1/bin/swaybg
gzipping man pages under /nix/store/0qh5946zvhs2hrv6wn50d8wys842bs2j-sway-1.0-beta.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0qh5946zvhs2hrv6wn50d8wys842bs2j-sway-1.0-beta.1/bin
patching script interpreter paths in /nix/store/0qh5946zvhs2hrv6wn50d8wys842bs2j-sway-1.0-beta.1
checking for references to /build in /nix/store/0qh5946zvhs2hrv6wn50d8wys842bs2j-sway-1.0-beta.1...
/nix/store/0jfzvh5rpgr8ljsm2svyk0fh1spzf23g-sway-0.15.2
/nix/store/0qh5946zvhs2hrv6wn50d8wys842bs2j-sway-1.0-beta.1
```
