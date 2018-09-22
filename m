From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvtm: refactor (fix on darwin)
Date: Sat, 22 Sep 2018 14:12:03 +0000
Message-ID: <47103.c423746893@nixpkgs.nixlore.dev>
In-Reply-To: <47103@nixpkgs.nixlore.dev>
References: <47103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47103#issuecomment-423746893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47103&attempt_id=ec19ffd8-877d-4712-a175-901fc54a472b)

The following builds were skipped because they don't evaluate on aarch64-linux: dtvm

Partial log (click to expand)
```
Cannot nix-instantiate `dtvm' because:
error: attribute 'dtvm' in selection path 'dtvm' not found

```
