From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] R: 3.6.3 --> 4.0.0 & update packages
Date: Tue, 28 Apr 2020 18:01:34 +0000
Message-ID: <86081.c620765271@nixpkgs.nixlore.dev>
In-Reply-To: <86081@nixpkgs.nixlore.dev>
References: <86081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86081#issuecomment-620765271
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit looks OK.

```
1 package marked as broken and skipped:
spark

6 package failed to build:
python37Packages.rpy2 python38Packages.rpy2 rstudio rstudioWrapper sage sageWithDoc
```

I think `rpy2` is already broken and `sage` is probably unrelated.  Any idea about `rstudio`?
