From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoclue2: 2.4.3 -> 2.4.7 and add wrapGAppsHook
Date: Wed, 11 Oct 2017 13:11:43 +0000
Message-ID: <30314.r68597607@nixpkgs.nixlore.dev>
In-Reply-To: <30314@nixpkgs.nixlore.dev>
References: <30314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30314#pullrequestreview-68597607
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine, looks safe according to [changelog](https://cgit.freedesktop.org/geoclue/tree/NEWS?id=2.4.7).

```
$ maintainers/scripts/rebuild-amount.sh master
Estimating rebuild amount by counting changed Hydra jobs.
     14 x86_64-darwin
    104 x86_64-linux
```
