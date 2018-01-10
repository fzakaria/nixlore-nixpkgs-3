From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: 0.25.3 -> 0.26
Date: Wed, 10 Jan 2018 11:58:32 +0000
Message-ID: <33680.r87811449@nixpkgs.nixlore.dev>
In-Reply-To: <33680@nixpkgs.nixlore.dev>
References: <33680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33680#pullrequestreview-87811449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  /nix/store/10xmmfr0z4jw34z7fhigi6zzagmyalz4-python3.6-python-notmuch-0.26.drv
  /nix/store/33y1fi8p4bmzrb2j830nli25q41z405w-python2.7-python-notmuch-0.26.drv
building path(s) ‘/nix/store/acn4c93dk40zmpwrkvd1jq00d39ii1cx-notmuch-0.26.tar.gz’
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
builder for ‘/nix/store/ilyjm12vyjs6z6s3r3hiy5zngrpx0sfv-notmuch-0.26.tar.gz.drv’ failed with exit code 254
cannot build derivation ‘/nix/store/wxwxrzwsbz239jvpk02x18cmc57ay40h-notmuch-0.26.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/33y1fi8p4bmzrb2j830nli25q41z405w-python2.7-python-notmuch-0.26.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/10xmmfr0z4jw34z7fhigi6zzagmyalz4-python3.6-python-notmuch-0.26.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/10xmmfr0z4jw34z7fhigi6zzagmyalz4-python3.6-python-notmuch-0.26.drv’, ‘/nix/store/33y1fi8p4bmzrb2j830nli25q41z405w-python2.7-python-notmuch-0.26.drv’, ‘/nix/store/wxwxrzwsbz239jvpk02x18cmc57ay40h-notmuch-0.26.drv’ failed
```
