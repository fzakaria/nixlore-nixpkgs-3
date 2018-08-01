From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadence: init at 0.9.0
Date: Wed, 01 Aug 2018 01:59:18 +0000
Message-ID: <44281.c409423878@nixpkgs.nixlore.dev>
In-Reply-To: <44281@nixpkgs.nixlore.dev>
References: <44281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44281#issuecomment-409423878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44281&attempt_id=c7e1ab50-c173-464e-9581-e89d6ed21810)

Attempted: cadence

Partial log (click to expand)
```
/nix/store/1xsrld71jv2mqg1manafbkcrgqxndpfi-cadence/share/cadence/src/catia.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/bin/python3"
/nix/store/1xsrld71jv2mqg1manafbkcrgqxndpfi-cadence/share/cadence/src/claudia_launcher.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/bin/python3"
/nix/store/1xsrld71jv2mqg1manafbkcrgqxndpfi-cadence/share/cadence/src/canvaspreviewframe.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/bin/python3"
/nix/store/1xsrld71jv2mqg1manafbkcrgqxndpfi-cadence/share/cadence/src/patchcanvas.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/bin/python3"
/nix/store/1xsrld71jv2mqg1manafbkcrgqxndpfi-cadence/share/cadence/src/jacksettings.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/bin/python3"
/nix/store/1xsrld71jv2mqg1manafbkcrgqxndpfi-cadence/share/cadence/src/jacklib_helpers.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/bin/python3"
/nix/store/1xsrld71jv2mqg1manafbkcrgqxndpfi-cadence/share/cadence/src/cadence_aloop_daemon.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/1xsrld71jv2mqg1manafbkcrgqxndpfi-cadence...
postPatchMkspecs
/nix/store/1xsrld71jv2mqg1manafbkcrgqxndpfi-cadence
```
