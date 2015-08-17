From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: patch to (optionally) hide programme paths
Date: Mon, 17 Aug 2015 22:32:07 +0000
Message-ID: <9307.c131982960@nixpkgs.nixlore.dev>
In-Reply-To: <9307@nixpkgs.nixlore.dev>
References: <9307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9307#issuecomment-131982960
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe just 

```
  patches = [fetchurl {
    url = https://github.com/nckx/htop/commit/293eec4265e1a2555bffe351c5a85d6f55f1a52b.diff
    sha256 = ...
  }]
```

saves us from having to save it in nixpkgs.
