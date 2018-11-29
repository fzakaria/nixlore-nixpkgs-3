From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS: ranlib timestamp resolution bugs break parallel builds?
Date: Thu, 29 Nov 2018 14:35:17 +0000
Message-ID: <51221.c442855335@nixpkgs.nixlore.dev>
In-Reply-To: <51221@nixpkgs.nixlore.dev>
References: <51221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51221#issuecomment-442855335
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option: any reason to not use ar/ranlib from binutils instead of using Apple's? I'm not fully aware of the particularities of Darwin so maybe there's an obvious reason why this is impossible. Might be worth giving it a shot.

If it's not possible, patching cctools' ranlib should be pretty easy anyway.
