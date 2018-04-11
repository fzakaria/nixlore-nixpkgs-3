From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme service: generate a CA for self-signed certificate
Date: Wed, 11 Apr 2018 04:49:09 +0000
Message-ID: <38372.c380326174@nixpkgs.nixlore.dev>
In-Reply-To: <38372@nixpkgs.nixlore.dev>
References: <38372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38372#issuecomment-380326174
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test error seems to be

```
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
```

...which seems unrelated.

The changes look good to me.
