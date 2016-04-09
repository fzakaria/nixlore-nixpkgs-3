From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2016.02.13 -> 2016.04.06
Date: Sat, 09 Apr 2016 18:00:18 +0000
Message-ID: <14558.c207822935@nixpkgs.nixlore.dev>
In-Reply-To: <14558@nixpkgs.nixlore.dev>
References: <14558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14558#issuecomment-207822935
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis fails with

```
Checking for libavutil AV_PIX_FMT_MMAL                                    : pafy (unittest.loader._FailedTest) ... ERROR

======================================================================
ERROR: pafy (unittest.loader._FailedTest)
----------------------------------------------------------------------
AttributeError: module 'pafy' has no attribute 'pafy'
```

Looks unrelated.
