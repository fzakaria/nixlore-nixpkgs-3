From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: openssl / libcrypto error
Date: Mon, 28 Nov 2016 01:34:48 +0000
Message-ID: <20726.c263164496@nixpkgs.nixlore.dev>
In-Reply-To: <20726@nixpkgs.nixlore.dev>
References: <20726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20726#issuecomment-263164496
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh  Using #20721 I've checked every instance of `libcrypto.so.1.0.0` (both 32 and 64 bit) in my built steam-fhs, and they all define `OPENSSL_1.0.0`.

Could you confirm that you still get this same error message, and if so, we'll probably need some more info (strace or LD_DEBUG?).
