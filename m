From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hex2nix needs updating
Date: Tue, 13 Jun 2017 09:38:03 +0000
Message-ID: <26544.c308062425@nixpkgs.nixlore.dev>
In-Reply-To: <26544@nixpkgs.nixlore.dev>
References: <26544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26544#issuecomment-308062425
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying the following now. So far so good.

```
hex2nix -r https://raw.githubusercontent.com/yurrriq/hex-pm-registry-snapshots/master/registry.ets.gz -o pkgs/development/beam-modules
```

Related: https://github.com/erlang-nix/hex-pm-registry-snapshots/pull/3
