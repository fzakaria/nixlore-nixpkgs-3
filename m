From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: load configuration files from global sysconfdir /etc
Date: Thu, 05 Jan 2017 10:26:46 +0000
Message-ID: <21648.c270612224@nixpkgs.nixlore.dev>
In-Reply-To: <21648@nixpkgs.nixlore.dev>
References: <21648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21648#issuecomment-270612224
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/tmp/nix-build-samba-4.5.3.drv-0/samba-4.5.3/librpc/idl/auth.idl:107: error: Unable to determine origin of type struct cli_credentials`

AFAICT this is pretty much unrelated to my change.
