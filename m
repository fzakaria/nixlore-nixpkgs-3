From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono-addins: 1.2 -> 1.3.3
Date: Thu, 20 Sep 2018 15:46:51 +0000
Message-ID: <46999.c423233570@nixpkgs.nixlore.dev>
In-Reply-To: <46999@nixpkgs.nixlore.dev>
References: <46999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46999#issuecomment-423233570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46999&attempt_id=8900cba9-8f4e-4a6e-8b63-486bf58cc672)

Attempted: mono-addins

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g0cnjbnqq8aqmlp7jq8g7yf97ssm4yyl-mono-addins-1.3.3
gzipping man pages under /nix/store/g0cnjbnqq8aqmlp7jq8g7yf97ssm4yyl-mono-addins-1.3.3/share/man/
patching script interpreter paths in /nix/store/g0cnjbnqq8aqmlp7jq8g7yf97ssm4yyl-mono-addins-1.3.3
/nix/store/g0cnjbnqq8aqmlp7jq8g7yf97ssm4yyl-mono-addins-1.3.3/bin/mautil: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/g0cnjbnqq8aqmlp7jq8g7yf97ssm4yyl-mono-addins-1.3.3...
/nix/store/g0cnjbnqq8aqmlp7jq8g7yf97ssm4yyl-mono-addins-1.3.3
```
