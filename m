From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: fix the build with poppler-0.67.0
Date: Wed, 01 Aug 2018 07:52:07 +0000
Message-ID: <44283.c409484062@nixpkgs.nixlore.dev>
In-Reply-To: <44283@nixpkgs.nixlore.dev>
References: <44283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44283#issuecomment-409484062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44283&attempt_id=d738ef3f-efa5-4667-a241-4bfced2ad147)

Attempted: cups-filters, system-config-printer

Partial log (click to expand)
```
/nix/store/9qcf8a4wdvhayv2dywwpak01b593x7a4-system-config-printer-1.5.11/share/system-config-printer/check-device-ids.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/grlcs2s6hzmra5r6sdb2l612q3002ssn-python3-3.6.6/bin/python3"
/nix/store/9qcf8a4wdvhayv2dywwpak01b593x7a4-system-config-printer-1.5.11/share/system-config-printer/pysmb.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/grlcs2s6hzmra5r6sdb2l612q3002ssn-python3-3.6.6/bin/python3"
/nix/store/9qcf8a4wdvhayv2dywwpak01b593x7a4-system-config-printer-1.5.11/share/system-config-printer/scp-dbus-service.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/grlcs2s6hzmra5r6sdb2l612q3002ssn-python3-3.6.6/bin/python3"
/nix/store/9qcf8a4wdvhayv2dywwpak01b593x7a4-system-config-printer-1.5.11/share/system-config-printer/system-config-printer.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/grlcs2s6hzmra5r6sdb2l612q3002ssn-python3-3.6.6/bin/python3"
/nix/store/9qcf8a4wdvhayv2dywwpak01b593x7a4-system-config-printer-1.5.11/share/system-config-printer/install-printerdriver.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/grlcs2s6hzmra5r6sdb2l612q3002ssn-python3-3.6.6/bin/python3"
/nix/store/9qcf8a4wdvhayv2dywwpak01b593x7a4-system-config-printer-1.5.11/share/system-config-printer/applet.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/grlcs2s6hzmra5r6sdb2l612q3002ssn-python3-3.6.6/bin/python3"
/nix/store/9qcf8a4wdvhayv2dywwpak01b593x7a4-system-config-printer-1.5.11/share/system-config-printer/troubleshoot/__init__.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/grlcs2s6hzmra5r6sdb2l612q3002ssn-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/9qcf8a4wdvhayv2dywwpak01b593x7a4-system-config-printer-1.5.11...
/nix/store/6v26pqp2xr4hj1pxa7wwj8w4hyzyqhif-cups-filters-1.20.4
/nix/store/9qcf8a4wdvhayv2dywwpak01b593x7a4-system-config-printer-1.5.11
```
