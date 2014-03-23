From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: Implement option to not check out submodules.
Date: Sun, 23 Mar 2014 16:33:17 +0000
Message-ID: <2010.c38387577@nixpkgs.nixlore.dev>
In-Reply-To: <2010@nixpkgs.nixlore.dev>
References: <2010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2010#issuecomment-38387577
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, it'd be easier to read if the option was called `fetchSubmodules`. Compare

```
fetchSubmodules = true
```

with

```
noSubModules = false
```

Both mean the same thing, but I think the first one is more natural because it doesn't use double negatives.
