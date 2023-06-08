From: "elmarsto" <elmarsto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mounting_NFS_=E2=80=93_unit_rpcstatd.service_not_found?=
Date: Thu, 08 Jun 2023 04:40:28 +0000
Message-ID: <76671.c1581881054@nixpkgs.nixlore.dev>
In-Reply-To: <76671@nixpkgs.nixlore.dev>
References: <76671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76671#issuecomment-1581881054
X-GitHub-Login: elmarsto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding (on 22.11):
> 
> ```
> boot.supportedFilesystems = [ "nfs" ];
> services.rpcbind.enable = true;
> ```
> 
> seems to fix this without requiring nfs server to be enabled.

For me as well. 23.05
