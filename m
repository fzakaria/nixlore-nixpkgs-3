From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sox: cherry-pick for release-14.12: Patches for CVE-2014-8145
Date: Mon, 16 Feb 2015 21:38:56 +0000
Message-ID: <6353.c74576366@nixpkgs.nixlore.dev>
In-Reply-To: <6353@nixpkgs.nixlore.dev>
References: <6353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6353#issuecomment-74576366
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am guessing the travis error

```
g++: internal compiler error: Killed (program cc1plus)
```

is not caused by this. I will go ahead and merge.
