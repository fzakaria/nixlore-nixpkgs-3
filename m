From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Wed, 12 Dec 2018 16:14:32 +0000
Message-ID: <51566.c446645470@nixpkgs.nixlore.dev>
In-Reply-To: <51566@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#issuecomment-446645470
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I think it should be like that for all module not just sssd. `account required pam_unix.so`.  when i fixed that for SSSD I mentioned that it should be like this for all modules but i thought maybe there was some use case for it being `sufficient` in nixos even thought all the other disto use `required`
