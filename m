From: "stubbfel" <stubbfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: odfpy build broken
Date: Sat, 20 Jan 2018 16:42:12 +0000
Message-ID: <33362.c359184433@nixpkgs.nixlore.dev>
In-Reply-To: <33362@nixpkgs.nixlore.dev>
References: <33362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33362#issuecomment-359184433
X-GitHub-Login: stubbfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

may is still broken. after an upgrade today (17.09.small) i got following test error 
```
======================================================================
ERROR: testAttributeForeign (teststyles.TestQattributes)
Test that you can add foreign attributes
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-odfpy-1.3.6.drv-0/odfpy-1.3.6/tests/teststyles.py", line 91, in testAttributeForeign
    s.index(u'xmlns:ns44="http://foreignuri.com"')
ValueError: substring not found

----------------------------------------------------------------------
```
