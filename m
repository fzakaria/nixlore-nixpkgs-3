From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Wed, 21 Mar 2018 11:43:11 +0000
Message-ID: <24288.c374910072@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-374910072
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth 

```
"We can solve any problem by introducing an extra level of indirection." -- Andrew Koenig
```

I am reminding people discussing this issue to reflect and meditate on the root issue that is causing this problem/concern. Encryption should not be used for fixing architectural flaws.

What are the assumptions of the nix store? What additional assumption should there be?
[Please read my original rant on this topic.](https://github.com/NixOS/nixpkgs/issues/18881#issuecomment-279585887)
