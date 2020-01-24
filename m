From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: Fix plugin url and hash
Date: Fri, 24 Jan 2020 22:55:31 +0000
Message-ID: <78257.c578334115@nixpkgs.nixlore.dev>
In-Reply-To: <78257@nixpkgs.nixlore.dev>
References: <78257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78257#issuecomment-578334115
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error trying to build this:

```
hash mismatch in fixed-output derivation '/nix/store/dizy1x4xhxs53wzzr77x9h39nm2pjv92-hplip-3.19.6-plugin.run':
  wanted: sha256:1fn8h1a5znjqjh071ifjdywr0xswc14286gwy6h9vvlh8hzrz347
  got:    sha256:1b5gys04kh41gg7r7rzlpdbc2f4jirl2ik22cd935mm85k7abfwq
```
