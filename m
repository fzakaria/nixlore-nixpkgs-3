From: "ticki" <ticki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchcargo is non-deterministic
Date: Wed, 31 May 2017 18:07:28 +0000
Message-ID: <14125.c305270122@nixpkgs.nixlore.dev>
In-Reply-To: <14125@nixpkgs.nixlore.dev>
References: <14125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14125#issuecomment-305270122
X-GitHub-Login: ticki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this is still an issue when building `exa`:
```

error: failed to load source for a dependency on `zoneinfo_compiled`

Caused by:
  Unable to update https://github.com/rust-datetime/zoneinfo-compiled.git#f56921ea

```

through AUR/exa-git.

cc @ogham
