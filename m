From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arm64: no go (golang is not supported)
Date: Sun, 01 Oct 2017 21:11:41 +0000
Message-ID: <24878.c333407070@nixpkgs.nixlore.dev>
In-Reply-To: <24878@nixpkgs.nixlore.dev>
References: <24878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24878#issuecomment-333407070
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
if stdenv.isAarch64 then "arm64"
```

I don't see this on master. Am I missing a PR?
