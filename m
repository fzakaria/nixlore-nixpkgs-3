From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okteta: 0.25.3 -> 0.25.4
Date: Thu, 11 Oct 2018 04:33:44 +0000
Message-ID: <48196.c428817565@nixpkgs.nixlore.dev>
In-Reply-To: <48196@nixpkgs.nixlore.dev>
References: <48196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48196#issuecomment-428817565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48196&attempt_id=72a789f2-b24f-43f9-a96c-7599ca19cff9)

Attempted: okteta

Partial log (click to expand)
```
shrinking /nix/store/hbgx617nl874z5hpf1afi0rqypyk2fa6-okteta-0.25.4/lib/libkasten3controllers.so.0.3.0
shrinking /nix/store/hbgx617nl874z5hpf1afi0rqypyk2fa6-okteta-0.25.4/lib/libkasten3gui.so.0.3.0
shrinking /nix/store/hbgx617nl874z5hpf1afi0rqypyk2fa6-okteta-0.25.4/lib/libkasten3core.so.0.3.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbgx617nl874z5hpf1afi0rqypyk2fa6-okteta-0.25.4/lib  /nix/store/hbgx617nl874z5hpf1afi0rqypyk2fa6-okteta-0.25.4/bin
patching script interpreter paths in /nix/store/hbgx617nl874z5hpf1afi0rqypyk2fa6-okteta-0.25.4
/nix/store/hbgx617nl874z5hpf1afi0rqypyk2fa6-okteta-0.25.4/bin/struct2osd: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hbgx617nl874z5hpf1afi0rqypyk2fa6-okteta-0.25.4...
postPatchMkspecs
postPatchMkspecs
```
