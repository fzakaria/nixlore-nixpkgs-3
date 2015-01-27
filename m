From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New packages: Hunspell dictionaries for English, Spanish, Italian and French.
Date: Tue, 27 Jan 2015 23:05:05 +0000
Message-ID: <5905.c71747647@nixpkgs.nixlore.dev>
In-Reply-To: <5905@nixpkgs.nixlore.dev>
References: <5905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5905#issuecomment-71747647
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and added English dictionaries too. There's a bit of repetition in the `installPhase` of some derivations, but haven't figured out a proper way to abstract that away. I'm still not that confortable with writing package derivations.

```
hunspellDicts.en-us      hunspell-dict-en-us-wordlist-2014.11.17
hunspellDicts.en-ca      hunspell-dict-en-ca-wordlist-2014.11.17
hunspellDicts.en-gb-ise  hunspell-dict-en-gb-ise-wordlist-2014.11.17
hunspellDicts.en-gb-ize  hunspell-dict-en-gb-ize-wordlist-2014.11.17
```
