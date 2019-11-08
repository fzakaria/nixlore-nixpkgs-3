From: "kindaro" <kindaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ghc` does not support Unicode, reports locale encoding ASCII.
Date: Fri, 08 Nov 2019 11:12:44 +0000
Message-ID: <64603.c551601025@nixpkgs.nixlore.dev>
In-Reply-To: <64603@nixpkgs.nixlore.dev>
References: <64603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64603#issuecomment-551601025
X-GitHub-Login: kindaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Awesome research, thank you. Setting `LOCALE_ARCHIVE` works, and it is a better solution than resetting `LC_ALL` because it does not affect other installations of `ghc`, such as `stack`'s.
