From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.0.4 -> 1.0.5
Date: Thu, 15 Nov 2018 19:39:52 +0000
Message-ID: <50424.c439164782@nixpkgs.nixlore.dev>
In-Reply-To: <50424@nixpkgs.nixlore.dev>
References: <50424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50424#issuecomment-439164782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50424&attempt_id=c39230ce-a33a-47b1-b7ab-6d7800854d11)

Attempted: flatpak

Partial log (click to expand)
```
shrinking /nix/store/8nrqpf1ig0xyvs4k0bpiqn382cc9ilpb-flatpak-1.0.5-installedTests/libexec/installed-tests/flatpak/httpcache
shrinking /nix/store/8nrqpf1ig0xyvs4k0bpiqn382cc9ilpb-flatpak-1.0.5-installedTests/libexec/installed-tests/flatpak/testlibrary
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8nrqpf1ig0xyvs4k0bpiqn382cc9ilpb-flatpak-1.0.5-installedTests/libexec
patching script interpreter paths in /nix/store/8nrqpf1ig0xyvs4k0bpiqn382cc9ilpb-flatpak-1.0.5-installedTests
/nix/store/8nrqpf1ig0xyvs4k0bpiqn382cc9ilpb-flatpak-1.0.5-installedTests/libexec/installed-tests/flatpak/oci-registry-client.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python"
/nix/store/8nrqpf1ig0xyvs4k0bpiqn382cc9ilpb-flatpak-1.0.5-installedTests/libexec/installed-tests/flatpak/oci-registry-server.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python"
/nix/store/8nrqpf1ig0xyvs4k0bpiqn382cc9ilpb-flatpak-1.0.5-installedTests/libexec/installed-tests/flatpak/http-utils-test-server.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/8nrqpf1ig0xyvs4k0bpiqn382cc9ilpb-flatpak-1.0.5-installedTests...
/nix/store/nm2iagmdaq7q1y8rxicc44r3wkvm6m6s-flatpak-1.0.5
```
