From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot boot linux_latest_hardened on lvm-on-luks anymore
Date: Fri, 08 May 2020 15:04:36 +0000
Message-ID: <87260.c625859687@nixpkgs.nixlore.dev>
In-Reply-To: <87260@nixpkgs.nixlore.dev>
References: <87260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87260#issuecomment-625859687
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What filesystem are you using?

If it's a mainlined filesystem, I don't believe hardened should've broken that. But it's probably depending on `CONFIG_AIO` which is disabled in hardened.
