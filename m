From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Mon, 29 Oct 2018 12:54:02 +0000
Message-ID: <49158.c433898863@nixpkgs.nixlore.dev>
In-Reply-To: <49158@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#issuecomment-433898863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49158&attempt_id=fe2d5b1b-88f1-434d-9c79-7fbaa02cc461)

Attempted: python2.pkgs.aioh2, python3.pkgs.aioh2, python3.pkgs.aiohttp-remotes, python2.pkgs.priority, python3.pkgs.priority, doh-proxy

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.aiohttp-remotes

Partial log (click to expand)
```
wrapping `/nix/store/bf0p3shj5vqa7jf182wnsyhg0g5apsn7-python3.6-doh-proxy-0.0.8/bin/doh-client'...
wrapping `/nix/store/bf0p3shj5vqa7jf182wnsyhg0g5apsn7-python3.6-doh-proxy-0.0.8/bin/doh-httpproxy'...
wrapping `/nix/store/bf0p3shj5vqa7jf182wnsyhg0g5apsn7-python3.6-doh-proxy-0.0.8/bin/doh-proxy'...
wrapping `/nix/store/bf0p3shj5vqa7jf182wnsyhg0g5apsn7-python3.6-doh-proxy-0.0.8/bin/doh-stub'...
/nix/store/z2dm1zyd9a9djxbqzif7qbd20k1qir4k-python2.7-aioh2-0.2.2
/nix/store/k24ay9yqpkk3k9cdang1idpy2ly03ivk-python3.6-aioh2-0.2.2
/nix/store/g6ydw8rbjrnjpb077mslyhw2wazbalz6-python3.6-aiohttp_remotes-0.1.2
/nix/store/1kvymgbgxvysyf42gqrq2qymfcasczsl-python2.7-priority-1.3.0
/nix/store/d19pl7k6x9sggvi43i49i7qqi4rhkz7h-python3.6-priority-1.3.0
/nix/store/bf0p3shj5vqa7jf182wnsyhg0g5apsn7-python3.6-doh-proxy-0.0.8
```
