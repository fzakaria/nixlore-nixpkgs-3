From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polygraph: 4.11.0 -> 4.12.0
Date: Wed, 15 Aug 2018 01:41:27 +0000
Message-ID: <44712.r146308609@nixpkgs.nixlore.dev>
In-Reply-To: <44712@nixpkgs.nixlore.dev>
References: <44712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44712#pullrequestreview-146308609
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Initial aarch64 error:

```
 No space left on device.
note: build failure may have been caused by lack of free disk space
```

Welp... [Seems to build fine when the resources are less constrained!](https://gist.github.com/1ff520dcea862e74939a4f8ec9d62e01)

* * *

Can't actually test this, don't have the knowledge required, but builds fine, seems to want to run.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
