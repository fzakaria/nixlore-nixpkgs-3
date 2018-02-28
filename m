From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thepeg: 2.1.1 -> 2.1.2
Date: Wed, 28 Feb 2018 04:58:55 +0000
Message-ID: <36054.c369121992@nixpkgs.nixlore.dev>
In-Reply-To: <36054@nixpkgs.nixlore.dev>
References: <36054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36054#issuecomment-369121992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36054&attempt_id=bd455eab-2cd7-4a2e-a46a-1d0ca1ebae1b)

Partial log (click to expand)
```
shrinking /nix/store/1zly7ahsqvwvhx0631c06x1k6f949pg5-thepeg-2.1.2/lib/ThePEG/WeakToHadronsDecayer.so.25.0.0
/nix/store/1zly7ahsqvwvhx0631c06x1k6f949pg5-thepeg-2.1.2
shrinking /nix/store/1zly7ahsqvwvhx0631c06x1k6f949pg5-thepeg-2.1.2/lib/ThePEG/Tau2HadronsDecayer.so.25.0.0
shrinking /nix/store/1zly7ahsqvwvhx0631c06x1k6f949pg5-thepeg-2.1.2/lib/ThePEG/MadGraphReader.so.25.0.0
shrinking /nix/store/1zly7ahsqvwvhx0631c06x1k6f949pg5-thepeg-2.1.2/lib/ThePEG/DeltaMeasureCuts.so.25.0.0
shrinking /nix/store/1zly7ahsqvwvhx0631c06x1k6f949pg5-thepeg-2.1.2/lib/ThePEG/StandardCKM.so.25.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1zly7ahsqvwvhx0631c06x1k6f949pg5-thepeg-2.1.2/lib  /nix/store/1zly7ahsqvwvhx0631c06x1k6f949pg5-thepeg-2.1.2/bin 
patching script interpreter paths in /nix/store/1zly7ahsqvwvhx0631c06x1k6f949pg5-thepeg-2.1.2
checking for references to /tmp/nix-build-thepeg-2.1.2.drv-0 in /nix/store/1zly7ahsqvwvhx0631c06x1k6f949pg5-thepeg-2.1.2...
```
