From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Update to 1.6.1
Date: Tue, 05 Nov 2013 14:27:44 +0000
Message-ID: <1175.c27776292@nixpkgs.nixlore.dev>
In-Reply-To: <1175@nixpkgs.nixlore.dev>
References: <1175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1175#issuecomment-27776292
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I tried 1.6.0 (maybe even 1.6.1) and it had the same problem, namely that the clock in the VM is set to the boot time, rather than current time, of the host. So many Autoconf builds will fail because the sources are in the future.
