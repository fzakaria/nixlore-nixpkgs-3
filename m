From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.0.5 -> 2.1.1
Date: Sat, 15 Aug 2015 18:49:03 +0000
Message-ID: <9252.c131424588@nixpkgs.nixlore.dev>
In-Reply-To: <9252@nixpkgs.nixlore.dev>
References: <9252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9252#issuecomment-131424588
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tail of their Travis builds:

```
make[2]: Leaving directory `/home/travis/build/audacity/audacity/src'
make[1]: Leaving directory `/home/travis/build/audacity/audacity/src'
Making all in tests
make[1]: Entering directory `/home/travis/build/audacity/audacity/tests'
make[1]: Nothing to be done for `all'.
make[1]: Leaving directory `/home/travis/build/audacity/audacity/tests'
make[1]: Entering directory `/home/travis/build/audacity/audacity'
rm -f audacity
cp src/audacity audacity
[ -e plug-ins ] || ln -s ./plug-ins
[ -e nyquist ] || ln -s ./nyquist
[ -e locale ] || ln -s po locale
make[1]: Leaving directory `/home/travis/build/audacity/audacity'
travis_time:end:07d2e204:start=1439660826751284924,finish=1439661673312463236,duration=846561178312
[0K
[32;1mThe command "aclocal --install -I m4 && automake && ./configure && make" exited with 0.[0m

Done. Your build exited with 0.
```

No tests.
