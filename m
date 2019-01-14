From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go-ipfs can't get a MIME type list
Date: Mon, 14 Jan 2019 18:30:18 +0000
Message-ID: <53550.c454110447@nixpkgs.nixlore.dev>
In-Reply-To: <53550@nixpkgs.nixlore.dev>
References: <53550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53550#issuecomment-454110447
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other software in nixpkgs is simply patched to use `${mailcap}/etc/mime.types` but i'm not so sure this is a good idea: making go depend on mailcap or another mime package could trigger a mass rebuild frequently.
I'm pinging go maintainers for an opinion: @cstrahan @orivej @velovix @Mic92
