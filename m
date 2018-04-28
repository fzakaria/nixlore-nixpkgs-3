From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Sat, 28 Apr 2018 11:06:22 +0000
Message-ID: <39482.c385166636@nixpkgs.nixlore.dev>
In-Reply-To: <39482@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#issuecomment-385166636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39482&attempt_id=94f6194f-72ed-45df-8239-9f0e360084fb)

Attempted: meguca

Partial log (click to expand)
```
npm ERR! network In most cases you are behind a proxy or have bad network settings.
npm ERR! network
npm ERR! network If you are behind a proxy, please make sure that the
npm ERR! network 'proxy' config is set properly.  See: 'npm help config'

npm ERR! Please include the following file with any support request:
npm ERR!     /build/meguca-4961e76/npm-debug.log
make: *** [Makefile:31: client_deps] Error 1
builder for '/nix/store/8ql02pxvrb20jw6h3qhqz4zn88aj4kjk-meguca-unstable-2018-04-25.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/8ql02pxvrb20jw6h3qhqz4zn88aj4kjk-meguca-unstable-2018-04-25.drv' failed
```
