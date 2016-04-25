From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapPython: drop python suffixes
Date: Mon, 25 Apr 2016 10:18:33 +0000
Message-ID: <14900.c214249622@nixpkgs.nixlore.dev>
In-Reply-To: <14900@nixpkgs.nixlore.dev>
References: <14900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14900#issuecomment-214249622
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I succeeded in building this locally:

```
Ran 712 tests in 20.101s

OK
/nix/store/gp9z8gx1x0cg7vs3mmqz3zgs3aqsrxwg-python3.5-joblib-0.9.4
```

Seems like a race condition to me...
