From: "jmettes" <jmettes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fan on Thinkpad x270 often locks at maximum speed after resume from suspend
Date: Mon, 16 Jul 2018 00:33:44 +0000
Message-ID: <43517.c405129914@nixpkgs.nixlore.dev>
In-Reply-To: <43517@nixpkgs.nixlore.dev>
References: <43517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43517#issuecomment-405129914
X-GitHub-Login: jmettes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this same problem on X1 Carbon Gen 5. I used to be able to close the lid a few times and it would stop the fan eventually. but now it seems to continue running...

I think it's a Linux problem. I dual boot with Windows, and when I open my lid from Windows it doesn't make the fan spin.

* OS: `Linux nixos 4.14.55 #1-NixOS SMP Wed Jul 11 14:29:25 UTC 2018 x86_64 GNU/Linux`
* nixos version: `18.09pre146002.d73fac6b102 (Jellyfish)`
* nix-env version: `nix-env (Nix) 2.0.4`
* channels: `unstable`
