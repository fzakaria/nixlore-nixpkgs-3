From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not gpg-sign git commits as git doesn't find `gpg`
Date: Fri, 18 Mar 2016 13:10:38 +0000
Message-ID: <12551.c198348304@nixpkgs.nixlore.dev>
In-Reply-To: <12551@nixpkgs.nixlore.dev>
References: <12551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12551#issuecomment-198348304
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow.

I did:

``` nix
 gnupg1compat = super.gnupg1compat.override { gnupg = self.gnupg21; };
```

In my overrides, tried it and it works now. Thank you for your support!
