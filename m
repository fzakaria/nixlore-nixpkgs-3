From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos default channel: use http instead of https
Date: Mon, 19 May 2014 09:25:18 +0000
Message-ID: <2688.c43481587@nixpkgs.nixlore.dev>
In-Reply-To: <2688@nixpkgs.nixlore.dev>
References: <2688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2688#issuecomment-43481587
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding

```
Defaults:root,%wheel env_keep+=CURL_CA_BUNDLE
```

to `sudoers` might suffice as a temporary solution, although its security is very questionable.
