From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixcloud.email:_a_simple_yet_powerful_abstracti?= =?utf-8?q?on_for_a_basic_mailser=E2=80=A6?=
Date: Thu, 14 Sep 2017 14:42:32 +0000
Message-ID: <29366.c329504228@nixpkgs.nixlore.dev>
In-Reply-To: <29366@nixpkgs.nixlore.dev>
References: <29366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29366#issuecomment-329504228
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had an discussion in IRC on how to load external modules and also other examples were provided:

In nix 1.12 there will be `builtins.fetchgit`:

```
imports = [ (fetchgit .../nixcloud.git) ];
```

An alternative is this project https://github.com/xtruder/nix-profiles.
