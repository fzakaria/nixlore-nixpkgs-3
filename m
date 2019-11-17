From: "rixed" <rixed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack: 3.0.1 -> 3.2.0
Date: Sun, 17 Nov 2019 23:03:50 +0000
Message-ID: <66615.c554798066@nixpkgs.nixlore.dev>
In-Reply-To: <66615@nixpkgs.nixlore.dev>
References: <66615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66615#issuecomment-554798066
X-GitHub-Login: rixed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also build on nixos, with this warning though:
```
warning: there are multiple derivations named 'msgpack-3.2.0'; using the first one
```

Note also that there is no meta section and therefore no maintainer.
Maybe it's time to fix this?
