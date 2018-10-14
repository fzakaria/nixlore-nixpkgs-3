From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pipenv: remove uncessary dependencies
Date: Sun, 14 Oct 2018 14:09:13 +0000
Message-ID: <48403.r164500093@nixpkgs.nixlore.dev>
In-Reply-To: <48403@nixpkgs.nixlore.dev>
References: <48403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48403#pullrequestreview-164500093
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

See `setup.py`: 
```
    setup_requires=["invoke", "parver"],
```

Please test with sandboxing enabled otherwise pip/setuptools will fetch dependencies from PyPI.
