From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Fri, 20 Mar 2020 13:23:53 +0000
Message-ID: <77383.rc395632325@nixpkgs.nixlore.dev>
In-Reply-To: <77383.rc395545822@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev> <77383.rc395545822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#discussion_r395632325
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/online/kit-chroot-symlinks.patch b/pkgs/applications/office/libreoffice/online/kit-chroot-symlinks.patch
> @@ -0,0 +1,81 @@
> +commit a745cbdee2f4571917b420553f8cbcd5f51a4cf0
> +Author: Martin Milata <martin@martinmilata.cz>
> +Date:   Thu Jan 30 17:44:31 2020 +0100
> +
> +    tdf#129895: handle symlinks when populating chroot

yup https://gerrit.libreoffice.org/c/online/+/87749
