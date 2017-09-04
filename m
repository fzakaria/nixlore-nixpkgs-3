From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Meson/ninja setup hooks
Date: Mon, 04 Sep 2017 02:00:17 +0000
Message-ID: <28444.c326849760@nixpkgs.nixlore.dev>
In-Reply-To: <28444@nixpkgs.nixlore.dev>
References: <28444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28444#issuecomment-326849760
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be also possible to set `checkPhase` to `mesontest`?

```
running tests
check flags: -j1 -l1 VERBOSE=y check
make: *** No rule to make target 'check'.  Stop.
```
