From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mounting_NFS_=E2=80=93_unit_rpcstatd.service_not_found?=
Date: Tue, 04 Jun 2024 12:31:21 +0000
Message-ID: <76671.c2147419052@nixpkgs.nixlore.dev>
In-Reply-To: <76671@nixpkgs.nixlore.dev>
References: <76671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76671#issuecomment-2147419052
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> 
> > boot.supportedFilesystems = [ "nfs" ];
> 
> > services.rpcbind.enable = true;
> 
> > ```
> 
> This is still the fix.

Thanks for documenting it but really if you add nfs it should enable nfs bind automatically - I guess this issue is open because it's not clear why it doesn't
