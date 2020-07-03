From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlsec: add library path to lt_dladdsearchdir
Date: Fri, 03 Jul 2020 21:09:30 +0000
Message-ID: <68488.c653677889@nixpkgs.nixlore.dev>
In-Reply-To: <68488@nixpkgs.nixlore.dev>
References: <68488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68488#issuecomment-653677889
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also trying to use `python-xmlsec` and it can't load the crypto library:
```
❯ python -c "import xmlsec"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
xmlsec.Error: (1, 'cannot load crypto library for xmlsec.')
```
@jtojnar in researching this problem I've seen your name pop up on related issues elsewhere.
