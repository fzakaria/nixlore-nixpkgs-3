From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bleachbit: 2.0 -> 2.2
Date: Sun, 14 Apr 2019 23:26:11 +0000
Message-ID: <59453.r226418849@nixpkgs.nixlore.dev>
In-Reply-To: <59453@nixpkgs.nixlore.dev>
References: <59453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59453#pullrequestreview-226418849
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds, but does not run.
```
[nix-shell:~/.cache/nix-review/pr-59453]$ ./results/bleachbit/bin/bleachbit --list
./results/bleachbit/bin/bleachbit: /nix/store/g8pgf3qmlh4889a60bvsdscjxyjrf32d-bleachbit-2.2/bin/.bleachbit-wrapped: /nix/store/q7zdxnlwwyj4f79w1jb0i6lpivs4fjw6-python-2.7.16/bin/python2.72: bad interpreter: No such file or directory
./results/bleachbit/bin/bleachbit: line 4: /nix/store/g8pgf3qmlh4889a60bvsdscjxyjrf32d-bleachbit-2.2/bin/.bleachbit-wrapped: Success
```
