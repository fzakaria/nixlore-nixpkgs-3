From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for ZFS Systemd Mount generator
Date: Wed, 23 Aug 2023 18:19:51 +0000
Message-ID: <62644.c1690425931@nixpkgs.nixlore.dev>
In-Reply-To: <62644@nixpkgs.nixlore.dev>
References: <62644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62644#issuecomment-1690425931
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco thank you for sharing that; I was running into similar problems discussed in this thread but using that snippet fixed things for me. I no longer need to specify `boot.zfs.forceImportAll`!
