From: "v217" <v217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Error_updating_nix_store_on_NFS:_removing_extended_attribut?= =?utf-8?q?e_=E2=80=98system.nfs4=5Facl=E2=80=99?=
Date: Fri, 25 Oct 2019 14:59:39 +0000
Message-ID: <29778.c546389287@nixpkgs.nixlore.dev>
In-Reply-To: <29778@nixpkgs.nixlore.dev>
References: <29778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29778#issuecomment-546389287
X-GitHub-Login: v217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an _easier_ workaround like granting the chattr rights to the user, who does the single-user-installation of `/nix` in ubuntu?  
`sudo nix-env ...` does not work.
