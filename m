From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: merge expressions of interpreters
Date: Wed, 02 Jan 2019 12:44:18 +0000
Message-ID: <53123.c450854603@nixpkgs.nixlore.dev>
In-Reply-To: <53123@nixpkgs.nixlore.dev>
References: <53123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53123#issuecomment-450854603
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 not sure whether to trust this function:
```
$(nix-build -A pkgsCross.musl64.python3)/bin/python -c "import platform; print(platform.python_compiler())"
GCC 7.4.0
```
