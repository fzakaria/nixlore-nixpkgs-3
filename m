From: "kinnrai" <kinnrai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-drawio-filter: 1.1 -> 1.2
Date: Sat, 26 Dec 2026 13:02:41 +0000
Message-ID: <607618.c8093666418@nixpkgs.nixlore.dev>
In-Reply-To: <607618@nixpkgs.nixlore.dev>
References: <607618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607618#issuecomment-8093666418
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226130241.2kuvkjiYK0hUDcrhOlU9FvGA16PzaZQdjRqd953r96Q@z>

@drupol Thanks for taking a look! I actually tried `pyprojectVersionPatchHook`, but upstream only has a `setup.py`, so it fails with:

```txt
FileNotFoundError: [Errno 2] No such file or directory: 'pyproject.toml'
```
