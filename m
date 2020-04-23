From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] linux: really remove 5.5
Date: Thu, 23 Apr 2020 06:21:19 +0000
Message-ID: <85845.c618203182@nixpkgs.nixlore.dev>
In-Reply-To: <85845@nixpkgs.nixlore.dev>
References: <85845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85845#issuecomment-618203182
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified locally with the ofborg evaluator, the failure is the release branch failing to eval.

I ran the following on the tip of both branches:

```
.../ofborg/ofborg/src/outpaths.nix
```

And this indeed fixes it.

Thank you!
