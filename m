From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python scipy: wrong tests are run
Date: Mon, 14 Dec 2015 22:18:15 +0000
Message-ID: <11720.c164577730@nixpkgs.nixlore.dev>
In-Reply-To: <11720@nixpkgs.nixlore.dev>
References: <11720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11720#issuecomment-164577730
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most errors are

```
ERROR: Failure: DeprecationWarning (inspect.getargspec() is deprecated, use inspect.signature() instead)
```

which are harmless according to https://github.com/scipy/scipy/issues/5298
