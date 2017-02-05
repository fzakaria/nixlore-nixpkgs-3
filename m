From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnfc on macOS
Date: Sun, 05 Feb 2017 23:01:46 +0000
Message-ID: <22450.c277557559@nixpkgs.nixlore.dev>
In-Reply-To: <22450@nixpkgs.nixlore.dev>
References: <22450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22450#issuecomment-277557559
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin Try running:

```
export DYLD_FRAMEWORK_PATH=/System/Library/Frameworks
```

in your nix-shell. see #20484
