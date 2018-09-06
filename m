From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.okteta: 0.25.2 -> 0.25.3
Date: Thu, 06 Sep 2018 23:06:24 +0000
Message-ID: <46221.c419269764@nixpkgs.nixlore.dev>
In-Reply-To: <46221@nixpkgs.nixlore.dev>
References: <46221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46221#issuecomment-419269764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46221&attempt_id=bc92107a-b85b-4a9a-ac2a-52a20fbc29ba)

Attempted: kdeApplications.okteta

Partial log (click to expand)
```
shrinking /nix/store/v8a6mwmxmhhia1q90720g1fgx0sj91q7-okteta-0.25.3/lib/libkasten3gui.so.0.3.0
shrinking /nix/store/v8a6mwmxmhhia1q90720g1fgx0sj91q7-okteta-0.25.3/lib/libokteta2core.so.0.9.1
shrinking /nix/store/v8a6mwmxmhhia1q90720g1fgx0sj91q7-okteta-0.25.3/bin/okteta
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v8a6mwmxmhhia1q90720g1fgx0sj91q7-okteta-0.25.3/lib  /nix/store/v8a6mwmxmhhia1q90720g1fgx0sj91q7-okteta-0.25.3/bin
patching script interpreter paths in /nix/store/v8a6mwmxmhhia1q90720g1fgx0sj91q7-okteta-0.25.3
/nix/store/v8a6mwmxmhhia1q90720g1fgx0sj91q7-okteta-0.25.3/bin/struct2osd: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/v8a6mwmxmhhia1q90720g1fgx0sj91q7-okteta-0.25.3...
postPatchMkspecs
postPatchMkspecs
```
