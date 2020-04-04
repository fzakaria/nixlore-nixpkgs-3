From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Sat, 04 Apr 2020 19:22:16 +0000
Message-ID: <84158.c609077068@nixpkgs.nixlore.dev>
In-Reply-To: <84158@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#issuecomment-609077068
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this when building an OVA image:

```
output '/nix/store/d8yv4bc0kw9j3dg9fc3n2lp8qlljf6i4-extra-utils' is not allowed to refer to the following paths:
  /nix/store/il5jhmg7m01sflpz1g582dvwsii6byb9-plymouth-2020-03-25
```
