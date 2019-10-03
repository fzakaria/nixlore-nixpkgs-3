From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for ZFS Systemd Mount generator
Date: Thu, 03 Oct 2019 22:31:25 +0000
Message-ID: <62644.c538154240@nixpkgs.nixlore.dev>
In-Reply-To: <62644@nixpkgs.nixlore.dev>
References: <62644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62644#issuecomment-538154240
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would need to make sure file systems mounted this way aren't present in `/etc/fstab`. Not sure what the right way to do that would be, considering the file systems will be in `hardware-configuration.nix`.
