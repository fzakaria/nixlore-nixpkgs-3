From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 0.27.0 -> 0.28.0
Date: Fri, 12 Jul 2019 07:27:08 +0000
Message-ID: <64633.c510779895@nixpkgs.nixlore.dev>
In-Reply-To: <64633@nixpkgs.nixlore.dev>
References: <64633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64633#issuecomment-510779895
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, you are using import from derivation:

```
srcs = (builtins.fromJSON (builtins.readFile src-deps-json));
```
