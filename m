From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB silently generates wrong config (cryptsetup default is now LUKS2)
Date: Sun, 17 May 2020 18:15:12 +0000
Message-ID: <65375.c629838719@nixpkgs.nixlore.dev>
In-Reply-To: <65375@nixpkgs.nixlore.dev>
References: <65375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65375#issuecomment-629838719
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I could take a stab at a warning PR. Would it be fair to emit a warnig of possible wrong configuration if `boot.loader.grub.enableCryptodisk` and `*.zfsSupport` are true?
Any suggestions on where to link for further info?
