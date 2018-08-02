From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmolcas: init at 20180529
Date: Thu, 02 Aug 2018 08:26:26 +0000
Message-ID: <44325.c409848090@nixpkgs.nixlore.dev>
In-Reply-To: <44325@nixpkgs.nixlore.dev>
References: <44325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44325#issuecomment-409848090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44325&attempt_id=02eef148-5e13-4118-b6f8-06ee891a7487)

Attempted: openmolcas

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9h7a9sdbdz4d0lynsik2k9cxn820psv-openmolcas-20180529/lib  /nix/store/l9h7a9sdbdz4d0lynsik2k9cxn820psv-openmolcas-20180529/bin  /nix/store/l9h7a9sdbdz4d0lynsik2k9cxn820psv-openmolcas-20180529/sbin
patching script interpreter paths in /nix/store/l9h7a9sdbdz4d0lynsik2k9cxn820psv-openmolcas-20180529
/nix/store/l9h7a9sdbdz4d0lynsik2k9cxn820psv-openmolcas-20180529/sbin/help_basis: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p6m6075ydqyai95lm9z3wq5q97z0ji4j-python3-3.6.6-env/bin/python3"
/nix/store/l9h7a9sdbdz4d0lynsik2k9cxn820psv-openmolcas-20180529/sbin/help_doc: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p6m6075ydqyai95lm9z3wq5q97z0ji4j-python3-3.6.6-env/bin/python3"
checking for references to /build in /nix/store/l9h7a9sdbdz4d0lynsik2k9cxn820psv-openmolcas-20180529...
moving /nix/store/l9h7a9sdbdz4d0lynsik2k9cxn820psv-openmolcas-20180529/sbin/* to /nix/store/l9h7a9sdbdz4d0lynsik2k9cxn820psv-openmolcas-20180529/bin
patching script interpreter paths in /nix/store/l9h7a9sdbdz4d0lynsik2k9cxn820psv-openmolcas-20180529/bin
/nix/store/l9h7a9sdbdz4d0lynsik2k9cxn820psv-openmolcas-20180529/bin/pymolcas: interpreter directive changed from "/usr/bin/env python" to "/nix/store/p6m6075ydqyai95lm9z3wq5q97z0ji4j-python3-3.6.6-env/bin/python"
/nix/store/l9h7a9sdbdz4d0lynsik2k9cxn820psv-openmolcas-20180529
```
