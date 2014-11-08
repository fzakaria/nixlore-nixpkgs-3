From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distributed-process-platform: add package
Date: Sat, 08 Nov 2014 00:09:11 +0000
Message-ID: <4881.c62234093@nixpkgs.nixlore.dev>
In-Reply-To: <4881@nixpkgs.nixlore.dev>
References: <4881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4881#issuecomment-62234093
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, I've stumbled across this notice in Travis log during preparation of the bug report:

```
NOTICE: Branch Tests (Relying on Non-Guaranteed Message Order) Can Fail Intermittently
```

So these failures are okay, I guess -- we can just do `doCheck = false`.
