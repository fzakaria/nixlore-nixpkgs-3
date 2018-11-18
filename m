From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amass: init at 2.8.3
Date: Sun, 18 Nov 2018 05:44:26 +0000
Message-ID: <50490.c439669538@nixpkgs.nixlore.dev>
In-Reply-To: <50490@nixpkgs.nixlore.dev>
References: <50490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50490#issuecomment-439669538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50490&attempt_id=25c647ef-adc7-4289-b511-d906341c6024)

Attempted: amass

Partial log (click to expand)
```
shrinking /nix/store/61jmnxd5pagaxvfci2fa6xqqsp7pzr6n-amass-2.8.3-bin/bin/amass.netdomains
shrinking /nix/store/61jmnxd5pagaxvfci2fa6xqqsp7pzr6n-amass-2.8.3-bin/bin/amass.viz
shrinking /nix/store/61jmnxd5pagaxvfci2fa6xqqsp7pzr6n-amass-2.8.3-bin/bin/amass
shrinking /nix/store/61jmnxd5pagaxvfci2fa6xqqsp7pzr6n-amass-2.8.3-bin/bin/amass.db
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/61jmnxd5pagaxvfci2fa6xqqsp7pzr6n-amass-2.8.3-bin/bin
patching script interpreter paths in /nix/store/61jmnxd5pagaxvfci2fa6xqqsp7pzr6n-amass-2.8.3-bin
checking for references to /build in /nix/store/61jmnxd5pagaxvfci2fa6xqqsp7pzr6n-amass-2.8.3-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/61jmnxd5pagaxvfci2fa6xqqsp7pzr6n-amass-2.8.3-bin
```
