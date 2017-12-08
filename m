From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: 3.3.6-pl1 -> 3.3.7
Date: Fri, 08 Dec 2017 21:44:04 +0000
Message-ID: <32476.c350379729@nixpkgs.nixlore.dev>
In-Reply-To: <32476@nixpkgs.nixlore.dev>
References: <32476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32476#issuecomment-350379729
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej @grahamc I'm not sure what ofborg is yet, but while reading the readme, I saw:
```
be gentle, preferably don't run mass rebuilds / massive builds like chromium on it
```
This triggers all browsers + libreoffice, plus other stuff.
Last time I updated this, I marked it as mass-rebuild, but that was considered over the top then, but you might want to reconsider ofborg.

I'll go back to reading what ofborg actually *is* now... ;)
