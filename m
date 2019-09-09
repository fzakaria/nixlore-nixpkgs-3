From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebkit build is aborted because of log size
Date: Mon, 09 Sep 2019 18:42:27 +0000
Message-ID: <68341.c529613096@nixpkgs.nixlore.dev>
In-Reply-To: <68341@nixpkgs.nixlore.dev>
References: <68341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68341#issuecomment-529613096
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its not the wrong source. It's just that qtwebkit is a dependency of messagelib.

```
nix show-derivation -f . kdeApplications.messagelib
```
