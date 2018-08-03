From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adb-sync: use python3
Date: Fri, 03 Aug 2018 17:32:32 +0000
Message-ID: <44409.c410323633@nixpkgs.nixlore.dev>
In-Reply-To: <44409@nixpkgs.nixlore.dev>
References: <44409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44409#issuecomment-410323633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44409&attempt_id=0a33b979-ae1c-42bd-b1c2-132e8d970535)

Attempted: adb-sync

Partial log (click to expand)
```
warning: entry 27 in symbol table refers to a non-existent section, skipping
warning: entry 28 in symbol table refers to a non-existent section, skipping
warning: entry 29 in symbol table refers to a non-existent section, skipping
warning: entry 30 in symbol table refers to a non-existent section, skipping
building '/nix/store/f6xph1syiclinj0bbbdgg6wxxnkrv444-adb-sync-2016-08-31.drv'...
installing
patching script interpreter paths in /nix/store/ms1csw4i94jxn3p8jl3w92ycs8nwq8lq-adb-sync-2016-08-31/bin
/nix/store/ms1csw4i94jxn3p8jl3w92ycs8nwq8lq-adb-sync-2016-08-31/bin/adb-sync: interpreter directive changed from "/usr/bin/python" to "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/bin/python"
/nix/store/ms1csw4i94jxn3p8jl3w92ycs8nwq8lq-adb-sync-2016-08-31/bin/adb-channel: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/ms1csw4i94jxn3p8jl3w92ycs8nwq8lq-adb-sync-2016-08-31
```
