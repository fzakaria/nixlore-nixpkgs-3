From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: Search for matching Cargo.toml in sub directories
Date: Mon, 09 Mar 2020 20:39:33 +0000
Message-ID: <82155.c596767679@nixpkgs.nixlore.dev>
In-Reply-To: <82155@nixpkgs.nixlore.dev>
References: <82155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82155#issuecomment-596767679
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildRustCrateTests on x86_64-darwin` times out on building rustc itself:

```
building of '/nix/store/na14i3gf8w4wl60kbhia9gp2a388b21d-rustc-1.41.0.drv' timed out after 3600 seconds
```

https://logs.nix.ci/?attempt_id=cc2ccc7c-25d3-4115-b4bf-8f068cff8650&key=nixos%2Fnixpkgs.82155
