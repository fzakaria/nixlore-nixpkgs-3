From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Make it possible to boot NixOS from a SCSI Disk on KVM"
Date: Thu, 18 Jun 2015 09:38:39 +0000
Message-ID: <8371.c113091067@nixpkgs.nixlore.dev>
In-Reply-To: <8371@nixpkgs.nixlore.dev>
References: <8371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8371#issuecomment-113091067
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted to replace it with https://github.com/NixOS/nixpkgs/issues/8372 which updates both the `qemu-guest` and `all-hardware` profiles. The original pull request only modified the `qemu-guest`.
