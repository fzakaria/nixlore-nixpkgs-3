From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson builds failing on i686-linux
Date: Thu, 14 Nov 2019 20:59:43 +0000
Message-ID: <73417.c554076939@nixpkgs.nixlore.dev>
In-Reply-To: <73417@nixpkgs.nixlore.dev>
References: <73417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73417#issuecomment-554076939
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is just weird. On `cd87f1ba^` (3cf749b5) I see the following in logs:

```
C compiler for the host machine: /nix/store/d915ffl08q1yckm2laqwvjj55ykjq6vd-gcc-wrapper-8.3.0/bin/cc (gcc 8.3.0 "gcc (GCC) 8.3.0")
```

Comparing the two does not show anything suspicious:

/nix/store/d915ffl08q1yckm2laqwvjj55ykjq6vd-gcc-wrapper-8.3.0/bin/cc
/nix/store/38rh09iclvs97fisbgy8fg6wxr33ijr1-gcc-wrapper-8.3.0/bin/cc
