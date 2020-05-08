From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot boot linux_latest_hardened on lvm-on-luks anymore
Date: Fri, 08 May 2020 15:37:26 +0000
Message-ID: <87260.c625875137@nixpkgs.nixlore.dev>
In-Reply-To: <87260@nixpkgs.nixlore.dev>
References: <87260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87260#issuecomment-625875137
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much for the reponse :)

It's `ext4 on lvm on luks` for `/`, hopefully still mainlined ? ;) 
I can try to compile the kernel with `CONFIG_AIO` set but otherwise with hardened settings enabled and see if it helps ?
