From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.34.2 -> 1.35.0
Date: Sat, 15 Jun 2019 20:30:20 +0000
Message-ID: <63099.c502397239@nixpkgs.nixlore.dev>
In-Reply-To: <63099@nixpkgs.nixlore.dev>
References: <63099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63099#issuecomment-502397239
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS seems to have a build problem:

https://logs.nix.ci/?key=nixos/nixpkgs.63099&attempt_id=6794ed4e-fcbd-4308-9fe9-458a9a87bc95

```
error: install_name_tool: changing install names or rpaths can't be redone for: /nix/store/mxb4iiivxv30qvwi7z21xkzhz28175hc-rustc-bootstrap-1.34.2/lib/librustc_typeck-f577d18db8fe4627.dylib (for architecture x86_64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
```
