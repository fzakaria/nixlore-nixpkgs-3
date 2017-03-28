From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Tue, 28 Mar 2017 23:59:06 +0000
Message-ID: <24386.c289940976@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-289940976
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickHu Sorry but I don't understand, I'm using `boot.initrd.prepend` in the same way you are proposing. Your one is called `/crypto_keyfile.bin` and mine is called `/luks-key.img` which gets decrypted and mapped to `/dev/mapper/luks-key-encrypted`. I noticed that you don't have your keyfile image being part of the Luks devices list, maybe that's the thing I'm missing?
