From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor ~200 package from python-packages.nix -> python-modules
Date: Mon, 15 Oct 2018 22:19:08 +0000
Message-ID: <48471.c430034099@nixpkgs.nixlore.dev>
In-Reply-To: <48471@nixpkgs.nixlore.dev>
References: <48471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48471#issuecomment-430034099
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do the following locally:

```
$ git rebase --onto upstream/staging b258a0e51dcea635eb4bdc49d7878774d6f1ee5f 86c673cd9f1e42df0b41eebfca6330718e8f6ea8
$ git push origin +HEAD:costrouc/refactor-to-python-modules
```

In this example `upstream` is the remote name of `https://github.com/NixOS/nixpkgs`
