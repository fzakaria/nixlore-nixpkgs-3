From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Huge font size in Anki 2.1
Date: Sat, 05 Jan 2019 23:06:04 +0000
Message-ID: <53464.c451699872@nixpkgs.nixlore.dev>
In-Reply-To: <53464@nixpkgs.nixlore.dev>
References: <53464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53464#issuecomment-451699872
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a [known bug](https://apps.ankiweb.net/docs/knownissues21.html#text-size) in anki 2.1

The workaround for me is setting `ANKI_WEBSCALE=0.5`.

Seems like this is not something we can/should fix in nixpkgs, closing.
