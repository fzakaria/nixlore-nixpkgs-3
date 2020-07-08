From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: Shared folders not working
Date: Wed, 08 Jul 2020 13:56:35 +0000
Message-ID: <46529.c655536831@nixpkgs.nixlore.dev>
In-Reply-To: <46529@nixpkgs.nixlore.dev>
References: <46529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46529#issuecomment-655536831
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have had success with `/run/current-system/sw/bin/vmhgfs-fuse`, but not with `${pkgs.open-vm-tools}/bin/vmhgfs-fuse`, which would be my instinct. Not sure if it's because the path is too long for fuse.
