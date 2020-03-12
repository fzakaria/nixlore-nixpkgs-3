From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: re2c failing to compile citing "suspicious ownership or permission"
Date: Thu, 12 Mar 2020 20:43:50 +0000
Message-ID: <82357.c598409864@nixpkgs.nixlore.dev>
In-Reply-To: <82357@nixpkgs.nixlore.dev>
References: <82357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82357#issuecomment-598409864
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the output of this?

```
nix show-config | grep build-users-group
```
