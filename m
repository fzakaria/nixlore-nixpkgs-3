From: "wilfreddenton" <wilfreddenton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgme-1.11.1 - does not provide gpgme.h header file
Date: Sun, 06 May 2018 21:04:05 +0000
Message-ID: <40039.c386913669@nixpkgs.nixlore.dev>
In-Reply-To: <40039@nixpkgs.nixlore.dev>
References: <40039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40039#issuecomment-386913669
X-GitHub-Login: wilfreddenton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the response. I tried `nix-shell -p gpgme` and then `stack build`. This resulted in the same error as before. Could you please explain why we'd expect using `nix-shell` to work in this case?

Is there a simple modification that can be made to the `gpgme` derivation so that it includes the development headers or would creating an entirely new derivation, perhaps named `libgpgme`, be a better option?
