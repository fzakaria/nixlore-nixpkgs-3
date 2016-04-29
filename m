From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-6_x : init at 6.0.0
Date: Fri, 29 Apr 2016 06:51:44 +0000
Message-ID: <15062.c215639756@nixpkgs.nixlore.dev>
In-Reply-To: <15062@nixpkgs.nixlore.dev>
References: <15062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15062#issuecomment-215639756
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like all the expressions are now basically the same, would it be possible to refactor things further so that they reduce to

```
import ./generic.nix {
  version = "...";
  sha256 = "...";
}
```

A larger question is whether we really need x versions of nodejs. Anyway, that's all I care to comment about this.
