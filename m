From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concat: init
Date: Tue, 20 Jun 2017 17:20:16 +0000
Message-ID: <26699.c309828054@nixpkgs.nixlore.dev>
In-Reply-To: <26699@nixpkgs.nixlore.dev>
References: <26699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26699#issuecomment-309828054
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, this is just

```nix
name: paths: symlinkJoin {
  inherit name paths;
}
```

🦅
