From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iscsiadm can't load modules, so let's update open-iscsi and patch it.
Date: Thu, 28 Apr 2016 18:50:07 +0000
Message-ID: <15060.c215525950@nixpkgs.nixlore.dev>
In-Reply-To: <15060@nixpkgs.nixlore.dev>
References: <15060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15060#issuecomment-215525950
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is no need to enable the modules within open-iscsi, they already exist within the kernel mainline, /nix/store/hash-linux-4.4.4/lib/modules/4.4.4/kernel/drivers/scsi/iscsi_tcp.ko.xz in my case
