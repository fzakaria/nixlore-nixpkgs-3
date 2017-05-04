From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watson: init at 1.4.0
Date: Thu, 04 May 2017 21:32:22 +0000
Message-ID: <25296.c299315171@nixpkgs.nixlore.dev>
In-Reply-To: <25296@nixpkgs.nixlore.dev>
References: <25296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25296#issuecomment-299315171
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but works for me :tm: 
The `nox` command evaluates without errors and running
```nix-build -A python27Packages.pytest-mock --check --verbose```

results in a `/nix/store` path with the same derivation
```
derivation is /nix/store/9yigrmspk0cdrmj6n6hhxsr7n099g090-python2.7-pytest-mock-1.6.0.drv
```
