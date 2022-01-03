From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: languagetool: desn't work with language other than english.
Date: Mon, 03 Jan 2022 11:31:08 +0000
Message-ID: <21283.c1004031789@nixpkgs.nixlore.dev>
In-Reply-To: <21283@nixpkgs.nixlore.dev>
References: <21283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21283#issuecomment-1004031789
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This in home manager worked for me:

```
    languagetool
  (myHunspell = hunspellWithDicts [
    hunspellDicts.en-gb-ise
    hunspellDicts.en-gb-ize
    hunspellDicts.en-us
    hunspellDicts.fr-any
    hunspellDicts.fr-moderne
  ])
```
