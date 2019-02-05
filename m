From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbsm build is slightly impure
Date: Tue, 05 Feb 2019 11:07:52 +0000
Message-ID: <46429.c460598603@nixpkgs.nixlore.dev>
In-Reply-To: <46429@nixpkgs.nixlore.dev>
References: <46429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46429#issuecomment-460598603
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of a few days ago, I'm seeing this on macOS Hydra builds, as well. There don't appear to be any recent changes to openbsm in nixpkgs, either, which is odd.

*edit* One difference between my failed build and @copumpkin's is this:

```
checking for /usr/include/mach/audit_triggers.defs... yes
```

but the compile-time error is exactly the same.
