From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Packaging PyCharm IDE
Date: Tue, 05 Aug 2014 05:16:55 +0000
Message-ID: <3198.c51150892@nixpkgs.nixlore.dev>
In-Reply-To: <3198@nixpkgs.nixlore.dev>
References: <3198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3198#issuecomment-51150892
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@geerds: Thanks. No more nitpicks :-)

Well, actually, there was one little hickup, but I squashed before pushing to master:

```
$ nix-build -A ideas.pycharm-community-313 --show-trace
error: while evaluating the attribute `license' of the derivation `pycharm-community-3.1.3' at /home/bfo/nixpkgs/pkgs/applications/editors/idea/pycharm.nix:11:12:
cannot coerce a set to a string, at /home/bfo/nixpkgs/pkgs/applications/editors/idea/pycharm.nix:11:12
```

I squashed all commits together and pushed to master in eaad8d6923a814092daa1cec9df14fa450bad0aa.
