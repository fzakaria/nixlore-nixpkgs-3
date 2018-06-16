From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNUTls not building
Date: Sat, 16 Jun 2018 11:42:55 +0000
Message-ID: <42092.c397806859@nixpkgs.nixlore.dev>
In-Reply-To: <42092@nixpkgs.nixlore.dev>
References: <42092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42092#issuecomment-397806859
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log doesn't show why the gnutls test failed.  It might be e.g. https://gitlab.com/gnutls/gnutls/issues/258

BTW, it seems that you did some changes forcing rebuild of such base packages (on eae4965117a I get different drv hashes).
