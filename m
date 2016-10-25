From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: enable module support
Date: Tue, 25 Oct 2016 13:37:57 +0000
Message-ID: <19288.c256036717@nixpkgs.nixlore.dev>
In-Reply-To: <19288@nixpkgs.nixlore.dev>
References: <19288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19288#issuecomment-256036717
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I tested again on a complete new NixOS (KVM/Qemu) on MasterBranch and the issue with php (needed from apache) is gone. 
So, rebase the commit and set enableModules = true as default, also remove LDFLAGS option and add your PostInstall?
