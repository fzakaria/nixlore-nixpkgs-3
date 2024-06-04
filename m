From: "anschott" <anschott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mounting_NFS_=E2=80=93_unit_rpcstatd.service_not_found?=
Date: Tue, 04 Jun 2024 12:29:20 +0000
Message-ID: <76671.c2147415093@nixpkgs.nixlore.dev>
In-Reply-To: <76671@nixpkgs.nixlore.dev>
References: <76671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76671#issuecomment-2147415093
X-GitHub-Login: anschott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> boot.supportedFilesystems = [ "nfs" ];
> services.rpcbind.enable = true;
> ```
This is still the fix.
