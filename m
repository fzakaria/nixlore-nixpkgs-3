From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package modem-manager-gui
Date: Thu, 25 Oct 2018 05:59:03 +0000
Message-ID: <48959.rc228042516@nixpkgs.nixlore.dev>
In-Reply-To: <48959@nixpkgs.nixlore.dev>
References: <48959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48959#discussion_r228042516
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/modem-manager-gui/remove-fhs-gdbm-check.patch b/pkgs/applications/networking/modem-manager-gui/remove-fhs-gdbm-check.patch
> @@ -0,0 +1,16 @@
> +--- a/configure	2018-10-25 14:19:33.361529316 +1100

This patch should no longer be required with meson.
