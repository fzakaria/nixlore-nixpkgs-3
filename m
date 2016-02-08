From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not gpg-sign git commits as git doesn't find `gpg`
Date: Mon, 08 Feb 2016 21:48:37 +0000
Message-ID: <12551.c181582538@nixpkgs.nixlore.dev>
In-Reply-To: <12551@nixpkgs.nixlore.dev>
References: <12551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12551#issuecomment-181582538
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there should be at least an option to override the CLI call, so I can override it to use gnupg2 instead of the gnupg1compat version, because this is actually blocking me from signing commits!

The git build infrastructure is a bit huge, so I don't know what I have to look at for doing this, so guidance would be appreciated!
