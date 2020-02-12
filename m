From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.redo: init at 2.0.3
Date: Wed, 12 Feb 2020 16:31:05 +0000
Message-ID: <79273.r357601295@nixpkgs.nixlore.dev>
In-Reply-To: <79273@nixpkgs.nixlore.dev>
References: <79273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79273#pullrequestreview-357601295
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

unfortunately the command is broken upstream, I made a PR [here](https://github.com/mozilla-releng/redo/pull/70)
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-79273]$ ./results/python37Packages.redo/bin/retry --help
Traceback (most recent call last):
  File "/nix/store/6sb9lp6jqv9pmmb5c23n1z6vg11prhai-python3.7-redo-2.0.3/bin/.retry-wrapped", line 9, in <module>
    sys.exit(main())
TypeError: main() missing 1 required positional argument: 'argv'
```
