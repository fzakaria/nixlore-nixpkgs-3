From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebox: enable structuredAttrs
Date: Tue, 22 Dec 2026 19:18:30 +0000
Message-ID: <605821.c7964348229@nixpkgs.nixlore.dev>
In-Reply-To: <605821@nixpkgs.nixlore.dev>
References: <605821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605821#issuecomment-7964348229
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rntpts this doesn't address the issue of the reproducible build, is that known/expected?

```
note: keeping build directory '/nix/var/nix/b/2lap9pmmhwwh0l2mqi1v0m777p'
error: derivation 'w337wlv5bjqznwlci0a9xg04r58qx1p8-homebox-0.27.1.drv' may not be deterministic: outputs differ
         output differs: output '/nix/store/3i3mmyiikz28w9s0zl3q3ynh2hhyrpzl-homebox-0.27.1' differs from '/nix/store/3i3mmyiikz28w9s0zl3q3ynh2hhyrpzl-homebox-0.27.1.check'
```
