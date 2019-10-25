From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Amazon Images for Aarch64
Date: Fri, 25 Oct 2019 14:56:58 +0000
Message-ID: <62042.c546388152@nixpkgs.nixlore.dev>
In-Reply-To: <62042@nixpkgs.nixlore.dev>
References: <62042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62042#issuecomment-546388152
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, ok, apparently EFI is specifically for aarch64, and one has to pass `--architecture arm64` to `import-image`, however there is probably something wrong on their end:

```
An error occurred (InvalidParameter) when calling the ImportImage operation: Parameter architecture=arm64 has an invalid format.
```
