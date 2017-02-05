From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] NFS improvements
Date: Sun, 05 Feb 2017 06:37:37 +0000
Message-ID: <22303.c277500861@nixpkgs.nixlore.dev>
In-Reply-To: <22303@nixpkgs.nixlore.dev>
References: <22303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22303#issuecomment-277500861
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this broke the NFS tests: http://hydra.nixos.org/job/nixos/unstable-small/nixos.tests.nfs3.x86_64-linux They started failing just after merge and restarting them doesn't seem to help.
