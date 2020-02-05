From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.33.1 -> 0.34.1
Date: Wed, 05 Feb 2020 15:52:36 +0000
Message-ID: <79282.c582474086@nixpkgs.nixlore.dev>
In-Reply-To: <79282@nixpkgs.nixlore.dev>
References: <79282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79282#issuecomment-582474086
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` failed with the following output:

```
builder for '/nix/store/ifsagdc7vcmb9zlqwk7rp3vqsphv08rf-starship-0.34.1.drv' failed with exit code 101; last 10 log lines:
  ...
  376 |         let node_dc = DirContents::from_path(&PathBuf::from(node.path()))?;
      |                                    ^^^^^^^^^ function or associated item not found in `context::DirContents`

  error: aborting due to 4 previous errors

  For more information about this error, try `rustc --explain E0599`.
  error: could not compile `starship`.
  warning: build failed, waiting for other jobs to finish...
  error: build failed
cannot build derivation '/nix/store/rz4ybw1h3nphk8pcfzpyy36viihfqsbb-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/rz4ybw1h3nphk8pcfzpyy36viihfqsbb-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79282
1 package failed to build:
starship
```
