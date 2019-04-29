From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kexec: don't clobber existing kexec-loaded kernel
Date: Mon, 29 Apr 2019 08:33:13 +0000
Message-ID: <60237.r231560909@nixpkgs.nixlore.dev>
In-Reply-To: <60237@nixpkgs.nixlore.dev>
References: <60237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60237#pullrequestreview-231560909
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This change is very welcome; I did not even know until now that `systemctl kexec` on NixOS had thrown away all the kernels I had manually loaded with `kexec -l` before!

Reviewed-by: nh2 <nh2@users.noreply.github.com>
