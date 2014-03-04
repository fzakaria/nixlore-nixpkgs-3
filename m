From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Update 1.5.2 -> 1.7.0
Date: Tue, 04 Mar 2014 20:49:58 +0000
Message-ID: <1816.c36672408@nixpkgs.nixlore.dev>
In-Reply-To: <1816@nixpkgs.nixlore.dev>
References: <1816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1816#issuecomment-36672408
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to keep track of things, PR #1619 proposes an update from 1.5.2 to 1.5.3 and wasn't merged because of

```
@edolstra wrote
Every QEMU version > 1.5.2 breaks our VM builds, as described here: #1175 
```

I have no idea whether 1.7.0 still has this problem, but I guess at least #1619 can be closed now.
