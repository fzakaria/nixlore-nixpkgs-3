From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtlyst: 1.1.0 -> 1.2.0
Date: Thu, 16 Aug 2018 17:49:02 +0000
Message-ID: <45121.c413629504@nixpkgs.nixlore.dev>
In-Reply-To: <45121@nixpkgs.nixlore.dev>
References: <45121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45121#issuecomment-413629504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45121&attempt_id=e4c45dbf-1632-4370-8766-35d7610f6791)

Attempted: virtlyst

Partial log (click to expand)
```
  libGrantlee_Templates.so.5 -> found: /nix/store/36y8zy21qccgipyl494qizyv3fdg93ps-grantlee-5.1.0/lib/libGrantlee_Templates.so.5
  libQt5Network.so.5 -> found: /nix/store/9wx9ik3xfibablzbyrr7j1a16hqrvfb9-qtbase-5.11.1/lib/libQt5Network.so.5
  libQt5Sql.so.5 -> found: /nix/store/9wx9ik3xfibablzbyrr7j1a16hqrvfb9-qtbase-5.11.1/lib/libQt5Sql.so.5
  libQt5Xml.so.5 -> found: /nix/store/9wx9ik3xfibablzbyrr7j1a16hqrvfb9-qtbase-5.11.1/lib/libQt5Xml.so.5
  libvirt.so.0 -> found: /nix/store/5ylqz5fmgf15mdfdc44pq898561kq3q7-libvirt-4.6.0/lib/libvirt.so.0
  libQt5Core.so.5 -> found: /nix/store/9wx9ik3xfibablzbyrr7j1a16hqrvfb9-qtbase-5.11.1/lib/libQt5Core.so.5
  libstdc++.so.6 -> found: /nix/store/4y33m4l4i69c8yr0lc09q0qmdy52anmf-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/6sdsgrcw9i60ln89wy4l7k035brhs6sv-cutelyst-2.5.1/lib:/nix/store/6sdsgrcw9i60ln89wy4l7k035brhs6sv-cutelyst-2.5.1/lib:/nix/store/6sdsgrcw9i60ln89wy4l7k035brhs6sv-cutelyst-2.5.1/lib:/nix/store/6sdsgrcw9i60ln89wy4l7k035brhs6sv-cutelyst-2.5.1/lib:/nix/store/6sdsgrcw9i60ln89wy4l7k035brhs6sv-cutelyst-2.5.1/lib:/nix/store/6sdsgrcw9i60ln89wy4l7k035brhs6sv-cutelyst-2.5.1/lib:/nix/store/36y8zy21qccgipyl494qizyv3fdg93ps-grantlee-5.1.0/lib:/nix/store/9wx9ik3xfibablzbyrr7j1a16hqrvfb9-qtbase-5.11.1/lib:/nix/store/9wx9ik3xfibablzbyrr7j1a16hqrvfb9-qtbase-5.11.1/lib:/nix/store/9wx9ik3xfibablzbyrr7j1a16hqrvfb9-qtbase-5.11.1/lib:/nix/store/5ylqz5fmgf15mdfdc44pq898561kq3q7-libvirt-4.6.0/lib:/nix/store/9wx9ik3xfibablzbyrr7j1a16hqrvfb9-qtbase-5.11.1/lib:/nix/store/4y33m4l4i69c8yr0lc09q0qmdy52anmf-gcc-7.3.0-lib/lib
postPatchMkspecs
/nix/store/4hwl4bgdwy4hqyaawnpmnzw8xdlvh4r4-virtlyst-1.2.0
```
