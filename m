From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell cannot find installed dictionaries when using nix-shell
Date: Sat, 30 Jan 2021 10:46:30 +0000
Message-ID: <34308.c770192472@nixpkgs.nixlore.dev>
In-Reply-To: <34308@nixpkgs.nixlore.dev>
References: <34308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34308#issuecomment-770192472
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde Ah I see. Thank you.
```
~ ❯ nix-shell -p aspell aspellDicts.en --pure

[nix-shell:~]$ 
```
