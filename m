From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcsd module: expose firmwarePCRs and kernelPCRs
Date: Sun, 02 Aug 2015 11:02:44 +0000
Message-ID: <9077.c127015300@nixpkgs.nixlore.dev>
In-Reply-To: <9077@nixpkgs.nixlore.dev>
References: <9077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9077#issuecomment-127015300
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468 That seems reasonable.

From TrustedGRUB2:
- PCR 10 Everything that is loaded from disk (grub2-modules, Linux-kernel, initrd, ntldr, etc.) // TODO: fonts, themes, locales
- PCR 11 contains all commandline arguments from scripts (e.g. grub.cfg) and those entered in the shell
- PCR 12 LUKS-header
