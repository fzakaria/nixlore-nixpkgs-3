From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: fix on darwin
Date: Sat, 06 Oct 2018 03:32:08 +0000
Message-ID: <47939.c427542366@nixpkgs.nixlore.dev>
In-Reply-To: <47939@nixpkgs.nixlore.dev>
References: <47939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47939#issuecomment-427542366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47939&attempt_id=6ff375af-6b7f-4440-a2ed-dc91fcaf3e98)

The following builds were skipped because they don't evaluate on x86_64-linux: webhook

Partial log (click to expand)
```
Cannot nix-instantiate `webhook' because:
error: attribute 'webhook' in selection path 'webhook' not found

```
