From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Fix typo `fixed-points` to `fixedPoints`
Date: Wed, 11 Jul 2018 21:19:44 +0000
Message-ID: <43387.c404313208@nixpkgs.nixlore.dev>
In-Reply-To: <43387@nixpkgs.nixlore.dev>
References: <43387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43387#issuecomment-404313208
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried applying this change (by hand, admittedly), and it doesn't appear to work.  I see:
```
error: value is a function while a set was expected
```
