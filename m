From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral: 0.2.6 -> 0.4.0
Date: Mon, 16 Sep 2019 04:11:11 +0000
Message-ID: <68478.c531635071@nixpkgs.nixlore.dev>
In-Reply-To: <68478@nixpkgs.nixlore.dev>
References: <68478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68478#issuecomment-531635071
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with

```
Collecting keyring>=19.0.0 (from maestral==0.4.0)
  ERROR: Could not find a version that satisfies the requirement keyring>=19.0.0 (from maestral==0.4.0) (from versions: none)
```

`keyring` is out of date.
