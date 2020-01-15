From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Buildkite agent fixup
Date: Wed, 15 Jan 2020 16:46:37 +0000
Message-ID: <77773.c574748651@nixpkgs.nixlore.dev>
In-Reply-To: <77773@nixpkgs.nixlore.dev>
References: <77773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77773#issuecomment-574748651
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about we do that as a different PR?

A third thing which would be *really* nice is making `metadata` an attribute set:

```
metadata = {
    queue = "test";
    another-thing = "whatever";
};
```

I never remember how to set metadata, and get it wrong. If it was an attribute set like this, it would be immediately obvious.
