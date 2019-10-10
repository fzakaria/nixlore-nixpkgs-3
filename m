From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Thu, 10 Oct 2019 19:19:25 +0000
Message-ID: <68135.c540739205@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-540739205
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review is reporting `gcsfuse` is failing to build. It's still going, I might report more.

```
  unpacking sources
  unpacking source archive /nix/store/rpjcp1vyrqs3h700r0l2gqal22jh5iv3-source
  source root is source
  patching sources
  configuring
  building
  Building subPackage .
  go: cannot find main module, but found vendor/vendor.json in /build/source
        to create a module there, run:
        go mod init
```

EDIT: That's about what's failing. @rvolosatovs I'll merge as soon as this is fixed. Thanks!
