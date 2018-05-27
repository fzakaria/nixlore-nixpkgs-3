From: "ddz" <ddz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.enable: udhcpc does only three retries, logic finicky
Date: Sun, 27 May 2018 20:14:13 +0000
Message-ID: <41012.c392362850@nixpkgs.nixlore.dev>
In-Reply-To: <41012@nixpkgs.nixlore.dev>
References: <41012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41012#issuecomment-392362850
X-GitHub-Login: ddz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `extraArgs` as a general option because I could foresee other use cases besides my particular use-case (I wanted to halt boot until a passphrase was provided over SSH). For my use-case, infinite retries would be a reasonable (and better, IMHO) default.
