From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: use matching binaryen version
Date: Tue, 20 Mar 2018 10:04:28 +0000
Message-ID: <37427.c374540842@nixpkgs.nixlore.dev>
In-Reply-To: <37427@nixpkgs.nixlore.dev>
References: <37427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37427#issuecomment-374540842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37427&attempt_id=f6e81fc8-cea9-4070-8afe-8218bb4b9a5f)

The following builds were skipped because they don't evaluate on x86_64-linux: emscriptenPackages.binaryen

Partial log (click to expand)
```
Cannot nix-instantiate `emscriptenPackages.binaryen' because:
error: attribute 'binaryen' in selection path 'emscriptenPackages.binaryen' not found

```
