From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mounting_NFS_=E2=80=93_unit_rpcstatd.service_not_found?=
Date: Thu, 28 Jan 2021 20:46:51 +0000
Message-ID: <76671.c769379254@nixpkgs.nixlore.dev>
In-Reply-To: <76671@nixpkgs.nixlore.dev>
References: <76671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76671#issuecomment-769379254
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue for me at least, however, for future readers, this can be worked around by enabling `services.nfs.server` - yes, enabling the server gives you the ability to use the NFS client in this case.
