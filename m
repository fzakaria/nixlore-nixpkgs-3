From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust platform: cross-compilation correct libs for build platform linking
Date: Mon, 14 Dec 2026 22:42:41 +0000
Message-ID: <592304.r6340955339@nixpkgs.nixlore.dev>
In-Reply-To: <592304@nixpkgs.nixlore.dev>
References: <592304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592304#pullrequestreview-6340955339
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I suggest a commit message like
```
rustPlatform.cargoSetupHook: fix pkg-config for build dependencies
```
