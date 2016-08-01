From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add file encoding to run_setup.py
Date: Mon, 01 Aug 2016 19:13:21 +0000
Message-ID: <17430.c236677830@nixpkgs.nixlore.dev>
In-Reply-To: <17430@nixpkgs.nixlore.dev>
References: <17430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17430#issuecomment-236677830
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

typically we add 

```
    LC_ALL = "en_US.UTF-8";
    buildInputs = [ pkgs.glibcLocales ];
```

to the derivation. Or is the issue different here?
