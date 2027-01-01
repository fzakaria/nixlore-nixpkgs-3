From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: disable CoreFoundation in bundled gettext on darwin
Date: Fri, 01 Jan 2027 07:03:26 +0000
Message-ID: <565511.c8275507533@nixpkgs.nixlore.dev>
In-Reply-To: <565511@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511#issuecomment-8275507533
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101070326.TWs0yO6Uljwoh-MO54nC5sHWUZT9554s1HT199dDImk@z>

> I think this can merge. Please rebase and add links in the comment so that we know when we can drop the hack.
> 
> 
> 
> ---
> 
> 
> 
> Note for other readers: pkgs.gettext is still affected by this bug and may need a separate hack if we are bothered enough before they fix it upstream.
> 
> 
> 
> BTW I'm curious which locales you use. I think it's not reproducible with e.g. `en_US` that is a valid locale. Perhaps there's some issue with the used locale config that trips gettext to fallback to the framework routine?

Thank you for approving. I was using en_FI (at least what I remember when debugging this issue).
