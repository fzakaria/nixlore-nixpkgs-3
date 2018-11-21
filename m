From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeRustPlatform: refactor to make it easier to understand
Date: Wed, 21 Nov 2018 13:53:23 +0000
Message-ID: <50878.c440669193@nixpkgs.nixlore.dev>
In-Reply-To: <50878@nixpkgs.nixlore.dev>
References: <50878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50878#issuecomment-440669193
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shows

```
x86_64-linux	tests.nixos-functions.nixosTest-test
x86_64-linux tests.nixos-functions.nixos-test
```

which is always there, so we can count this as a noop.
