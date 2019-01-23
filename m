From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/eval-config.nix: Add extraModules parameter for opt-in purity
Date: Wed, 23 Jan 2019 21:46:54 +0000
Message-ID: <51850.c456979001@nixpkgs.nixlore.dev>
In-Reply-To: <51850@nixpkgs.nixlore.dev>
References: <51850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51850#issuecomment-456979001
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, there will be `baseModules`, `modules` and `extraModules`. Quite a fun list!

Maybe better add `pure ? false` arg? Because `extraModules` can alwasy be specified by appending extra modules to `modules`.

cc @ottidmes
