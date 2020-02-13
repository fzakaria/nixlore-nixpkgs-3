From: "ookhoi" <ookhoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sky: change
Date: Thu, 13 Feb 2020 14:29:54 +0000
Message-ID: <80022.c585782649@nixpkgs.nixlore.dev>
In-Reply-To: <80022@nixpkgs.nixlore.dev>
References: <80022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80022#issuecomment-585782649
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sky cannot find `libcrypto`:
```
sky: error while loading shared libraries: libcrypto.so.1.0.0: cannot open shared object file: No such file or directory
```
