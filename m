From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Sun, 10 Nov 2019 18:38:21 +0000
Message-ID: <72828.c552221099@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-552221099
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is it called differently?

```perl
# nixos/lib/test-driver/Machine.pm

sub mustFail {
    fail @_;
}

sub mustSucceed {
    succeed @_;
}
```

They are synonyms of each other, so i dropped the `mustXXX` counterparts.
