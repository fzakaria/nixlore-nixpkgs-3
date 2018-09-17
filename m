From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroku: 5.6.32 -> 7.16.0
Date: Mon, 17 Sep 2018 21:59:28 +0000
Message-ID: <46804.c422185882@nixpkgs.nixlore.dev>
In-Reply-To: <46804@nixpkgs.nixlore.dev>
References: <46804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46804#issuecomment-422185882
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jdxcode regarding upstream documentation:

```
nix-env -iA heroku
```

will install the toolchain into the user's own profile (its own packages). This will also work on macOS. 18.09, which we release start of next month would be recommended for this, as the current release contains an outdated version. In future we can back port the cli more frequently to stable releases since updating is now less of a hassle.
