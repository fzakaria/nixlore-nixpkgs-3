From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.9.4 -> 1.10.1
Date: Mon, 23 Jul 2018 19:55:01 +0000
Message-ID: <44026.c407180747@nixpkgs.nixlore.dev>
In-Reply-To: <44026@nixpkgs.nixlore.dev>
References: <44026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44026#issuecomment-407180747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44026&attempt_id=e924c3ab-e93e-446e-9100-68eac9f8b92c)

Attempted: mutt

Partial log (click to expand)
```
./configure: fork: retry: Resource temporarily unavailable
./configure: fork: retry: Resource temporarily unavailable
./configure: fork: retry: Resource temporarily unavailable
./configure: fork: retry: Resource temporarily unavailable
./configure: fork: Resource temporarily unavailable
./configure: fork: retry: Resource temporarily unavailable
./configure: fork: Resource temporarily unavailable
./configure: fork: retry: Resource temporarily unavailable
builder for '/nix/store/165inirhpfzx5a1plya58hq1ybjgkc4x-mutt-1.10.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/165inirhpfzx5a1plya58hq1ybjgkc4x-mutt-1.10.1.drv' failed
```
