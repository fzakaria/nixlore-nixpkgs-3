From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: enable module support
Date: Fri, 07 Oct 2016 11:28:15 +0000
Message-ID: <19288.c252226181@nixpkgs.nixlore.dev>
In-Reply-To: <19288@nixpkgs.nixlore.dev>
References: <19288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19288#issuecomment-252226181
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid some mess with packages, that have openldap as dependencies, I added `enableModules` as paramter to package openldap (default: false) and add `openldap_enableModules` to `all-packages.nix`
Changed Nixos-Module Openldap to use the package with enabled modules.
