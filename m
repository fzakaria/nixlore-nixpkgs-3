From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Thu, 06 Sep 2018 21:55:21 +0000
Message-ID: <38991.c419253979@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-419253979
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea what kind of "fix in nixpkgs" you have in mind.  Locale archives have been traditionally provided _impurely_ in nixpkgs.  Yes, you could wrap everything with the archives for all languages, but most people probably wouldn't want that.  AFAIK the only consequence of this issue is not having locales, which doesn't sound too critical if it happens.  EDIT: I'm sorry if the comment sounds aggressive; feel free to suggest a fix (or even better, implement and test it).
