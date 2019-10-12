From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babeld: add test
Date: Sat, 12 Oct 2019 12:41:07 +0000
Message-ID: <71006.c541321371@nixpkgs.nixlore.dev>
In-Reply-To: <71006@nixpkgs.nixlore.dev>
References: <71006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71006#issuecomment-541321371
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, adding

```
passthru.tests.babel = nixosTests.babel;
```

to the `babel` package would make that test easier discoverable.
