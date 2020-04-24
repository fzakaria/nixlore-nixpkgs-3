From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FIDO2 luks support
Date: Fri, 24 Apr 2020 11:54:19 +0000
Message-ID: <77826.c618965797@nixpkgs.nixlore.dev>
In-Reply-To: <77826@nixpkgs.nixlore.dev>
References: <77826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77826#issuecomment-618965797
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry my wording could've been clearer and less strong. Thanks for calling me out on that.

I wasn't talking about `fido2luks` vs `fido2-hmac-secret` but about the dependencies they depend on that implement the interesting bits.
I was comparing https://github.com/Yubico/libfido2 and  https://github.com/shimunn/ctap here .

where `libfido2` seems more actively maintained and battle-tested (and also already used by the `openssh` that we package). 

Anyhow lets hope I can help debug with the `fido2luks` author to see if we can get it working on Yubikey 5. 

Thanks for helping debugging
