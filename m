From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 8.600.0 -> 9.100.5
Date: Tue, 28 Aug 2018 21:26:09 +0000
Message-ID: <45266.c416746262@nixpkgs.nixlore.dev>
In-Reply-To: <45266@nixpkgs.nixlore.dev>
References: <45266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45266#issuecomment-416746262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45266&attempt_id=f3cd4a6a-b567-47c0-8ec9-e82b1ac6b9e0)

Attempted: openmolcas

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxlq0615x2kqp6ybgq2vnscgh86v465f-openmolcas-20180529/lib  /nix/store/nxlq0615x2kqp6ybgq2vnscgh86v465f-openmolcas-20180529/bin  /nix/store/nxlq0615x2kqp6ybgq2vnscgh86v465f-openmolcas-20180529/sbin
patching script interpreter paths in /nix/store/nxlq0615x2kqp6ybgq2vnscgh86v465f-openmolcas-20180529
/nix/store/nxlq0615x2kqp6ybgq2vnscgh86v465f-openmolcas-20180529/sbin/help_doc: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/f8faqxx5kqzx0znbjijpc3rj2dnhc8y0-python3-3.6.6-env/bin/python3"
/nix/store/nxlq0615x2kqp6ybgq2vnscgh86v465f-openmolcas-20180529/sbin/help_basis: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/f8faqxx5kqzx0znbjijpc3rj2dnhc8y0-python3-3.6.6-env/bin/python3"
checking for references to /build in /nix/store/nxlq0615x2kqp6ybgq2vnscgh86v465f-openmolcas-20180529...
moving /nix/store/nxlq0615x2kqp6ybgq2vnscgh86v465f-openmolcas-20180529/sbin/* to /nix/store/nxlq0615x2kqp6ybgq2vnscgh86v465f-openmolcas-20180529/bin
patching script interpreter paths in /nix/store/nxlq0615x2kqp6ybgq2vnscgh86v465f-openmolcas-20180529/bin
/nix/store/nxlq0615x2kqp6ybgq2vnscgh86v465f-openmolcas-20180529/bin/pymolcas: interpreter directive changed from "/usr/bin/env python" to "/nix/store/f8faqxx5kqzx0znbjijpc3rj2dnhc8y0-python3-3.6.6-env/bin/python"
/nix/store/nxlq0615x2kqp6ybgq2vnscgh86v465f-openmolcas-20180529
```
