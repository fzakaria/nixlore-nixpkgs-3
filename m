From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add textlint rules and plugins
Date: Wed, 27 Mar 2019 22:46:43 +0000
Message-ID: <54443.c477375997@nixpkgs.nixlore.dev>
In-Reply-To: <54443@nixpkgs.nixlore.dev>
References: <54443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54443#issuecomment-477375997
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, your pr got burden under the other ones.
You said you would use, one would use it like this:

```console
$ textlint \
  --rule write-good \
  --rule no-start-duplicated-conjunction \
  --rule max-comma \
  --rule terminology \
  --rule period-in-list-item \
  --rule period-in-list-item \
  --rule unexpanded-acronym \
  --rule abbr-within-parentheses \
  --rule alex \
  --rule common-misspellings \
  --rule en-max-word-count \
  --rule diacritics \
  --rule stop-words \
  file_to_check
```

How can I bring the other packages get into scope? Do they just provide a binary each, that is picked up by texlint or do they need to be loaded as a library?
