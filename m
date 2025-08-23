From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mounting_NFS_=E2=80=93_unit_rpcstatd.service_not_found?=
Date: Sat, 23 Aug 2025 22:07:56 +0000
Message-ID: <76671.c3217441007@nixpkgs.nixlore.dev>
In-Reply-To: <76671@nixpkgs.nixlore.dev>
References: <76671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76671#issuecomment-3217441007
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not stale, I'm still experiencing this issue. I have no idea how but with NixOS Unstable in 2025-02 I managed to get a NFS mount working without `boot.supportedFilesystems = [ "nfs" ];`, on a custom live installer-based NixOS.
