From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: 5.16.3 -> 5.16.4
Date: Sat, 31 Mar 2018 08:34:11 +0000
Message-ID: <38191.c377676850@nixpkgs.nixlore.dev>
In-Reply-To: <38191@nixpkgs.nixlore.dev>
References: <38191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38191#issuecomment-377676850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38191&attempt_id=b73a6a76-bb4e-4e4b-aef5-bb68168d5cb3)

Attempted: osrm-backend

Partial log (click to expand)
```
shrinking /nix/store/1iwlsdcb61fp04y6dambl8ivra6ayf3v-osrm-backend-5.16.4/bin/osrm-contract
shrinking /nix/store/1iwlsdcb61fp04y6dambl8ivra6ayf3v-osrm-backend-5.16.4/bin/osrm-customize
shrinking /nix/store/1iwlsdcb61fp04y6dambl8ivra6ayf3v-osrm-backend-5.16.4/bin/osrm-partition
shrinking /nix/store/1iwlsdcb61fp04y6dambl8ivra6ayf3v-osrm-backend-5.16.4/bin/osrm-extract
shrinking /nix/store/1iwlsdcb61fp04y6dambl8ivra6ayf3v-osrm-backend-5.16.4/bin/osrm-components
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1iwlsdcb61fp04y6dambl8ivra6ayf3v-osrm-backend-5.16.4/lib  /nix/store/1iwlsdcb61fp04y6dambl8ivra6ayf3v-osrm-backend-5.16.4/bin
patching script interpreter paths in /nix/store/1iwlsdcb61fp04y6dambl8ivra6ayf3v-osrm-backend-5.16.4
checking for references to /build in /nix/store/1iwlsdcb61fp04y6dambl8ivra6ayf3v-osrm-backend-5.16.4...
/nix/store/1iwlsdcb61fp04y6dambl8ivra6ayf3v-osrm-backend-5.16.4
```
