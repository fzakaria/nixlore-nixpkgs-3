From: "akc" <akc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex doesn't find gpg
Date: Tue, 01 Jul 2014 12:26:31 +0000
Message-ID: <3103.c47649368@nixpkgs.nixlore.dev>
In-Reply-To: <3103@nixpkgs.nixlore.dev>
References: <3103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3103#issuecomment-47649368
X-GitHub-Login: akc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error goes away if I install gnupg1 into my profile, and thus add gpg to my $PATH. (I already had gpg2 in my $PATH.)
