From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: cleanup, use archive as a source
Date: Thu, 17 Dec 2015 11:55:52 +0000
Message-ID: <11675.c165434479@nixpkgs.nixlore.dev>
In-Reply-To: <11675@nixpkgs.nixlore.dev>
References: <11675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11675#issuecomment-165434479
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, so we have (in different places) `32bit` and `64bit`, `i386` and `x86_64`, `flash-plugin` and `flashplayer` and geez, even their naming conventions are completely different!

I'll look at this.

EDIT: Sigh, don't forget also `11_2r202_554` and `11.2.202.554`.
