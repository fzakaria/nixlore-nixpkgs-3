From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: bump registry and racerd
Date: Thu, 25 Aug 2016 10:56:44 +0000
Message-ID: <17944.c242348886@nixpkgs.nixlore.dev>
In-Reply-To: <17944@nixpkgs.nixlore.dev>
References: <17944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17944#issuecomment-242348886
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding exa, their Cargo.toml contains the following which probably causes the impurity:

```
[dependencies.zoneinfo_compiled]
git = "https://github.com/rust-datetime/zoneinfo-compiled.git"
```
