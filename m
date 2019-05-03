From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: languagetool: desn't work with language other than english.
Date: Fri, 03 May 2019 02:02:00 +0000
Message-ID: <21283.c488892068@nixpkgs.nixlore.dev>
In-Reply-To: <21283@nixpkgs.nixlore.dev>
References: <21283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21283#issuecomment-488892068
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unstable.hunspellWithDicts [ unstable.hunspellDicts.en-us ];` still breaks on "isn't":
```
Hunspell 1.7.0
isn't
& isn 9 0: sin, ins, ism, is, in, inn, ion, isl, is n
*
```
