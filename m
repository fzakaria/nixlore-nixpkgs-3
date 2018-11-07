From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtbase: add cf-private on darwin
Date: Wed, 07 Nov 2018 00:48:26 +0000
Message-ID: <49845.c436463196@nixpkgs.nixlore.dev>
In-Reply-To: <49845@nixpkgs.nixlore.dev>
References: <49845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49845#issuecomment-436463196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49845&attempt_id=77946fcd-cd76-4d63-a260-4d7261c34b2f)

Attempted: qt5.qtbase

Partial log (click to expand)
```
Removing empty /nix/store/g1y7p77my137cyw5ymqkrvj5l6a1rrfw-qtbase-5.11.1/bin/ and (possibly) its parents
Moving /nix/store/3zm2bdak3dh2camzg1a8nssn17r9zlfx-qtbase-5.11.1-bin/bin/uic to /nix/store/k6iaw5lx45381dd1jk3x1q5cm81f93ln-qtbase-5.11.1-dev/bin/uic
rmdir: failed to remove '/nix/store/3zm2bdak3dh2camzg1a8nssn17r9zlfx-qtbase-5.11.1-bin/bin': Directory not empty
updateToolPath: Updating `/nix/store/3zm2bdak3dh2camzg1a8nssn17r9zlfx-qtbase-5.11.1-bin/bin/uic' in `/nix/store/k6iaw5lx45381dd1jk3x1q5cm81f93ln-qtbase-5.11.1-dev/lib/cmake/Qt5Widgets/Qt5WidgetsConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/3zm2bdak3dh2camzg1a8nssn17r9zlfx-qtbase-5.11.1-bin/bin/moc' in `/nix/store/k6iaw5lx45381dd1jk3x1q5cm81f93ln-qtbase-5.11.1-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/3zm2bdak3dh2camzg1a8nssn17r9zlfx-qtbase-5.11.1-bin/bin/qmake' in `/nix/store/k6iaw5lx45381dd1jk3x1q5cm81f93ln-qtbase-5.11.1-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/3zm2bdak3dh2camzg1a8nssn17r9zlfx-qtbase-5.11.1-bin/bin/rcc' in `/nix/store/k6iaw5lx45381dd1jk3x1q5cm81f93ln-qtbase-5.11.1-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
Moving /nix/store/3zm2bdak3dh2camzg1a8nssn17r9zlfx-qtbase-5.11.1-bin/bin to /nix/store/k6iaw5lx45381dd1jk3x1q5cm81f93ln-qtbase-5.11.1-dev/bin
rmdir: failed to remove '/nix/store/3zm2bdak3dh2camzg1a8nssn17r9zlfx-qtbase-5.11.1-bin': Directory not empty
/nix/store/3zm2bdak3dh2camzg1a8nssn17r9zlfx-qtbase-5.11.1-bin
```
