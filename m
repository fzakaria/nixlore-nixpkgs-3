From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell cannot find installed dictionaries when using nix-shell
Date: Fri, 29 Jan 2021 23:30:41 +0000
Message-ID: <34308.c770103899@nixpkgs.nixlore.dev>
In-Reply-To: <34308@nixpkgs.nixlore.dev>
References: <34308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34308#issuecomment-770103899
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please revisit this again.

```
~ ❯ nix-shell -p aspell aspellDicts.en

[nix-shell:~]$ aspell dump dicts
en
en-variant_0
en-variant_1
...
...

[nix-shell:~]$ aspell dump dicts | wc -l
32
```
