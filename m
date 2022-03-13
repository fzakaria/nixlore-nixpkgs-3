From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Sun, 13 Mar 2022 03:27:04 +0000
Message-ID: <54707.c1066013873@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1066013873
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, I've been using linux and NixOS for some time... but this issue really cost me a lot of time. Maybe if the message were:

```
note: build failure may have been caused by lack of free disk space (A common cause is the default tmpOnTmpfs size is too small)
```

rather than just:

```
note: build failure may have been caused by lack of free disk space
```

that wouldn't have been the case.
