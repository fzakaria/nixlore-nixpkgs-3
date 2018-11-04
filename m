From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: fix darwin build
Date: Sun, 04 Nov 2018 09:22:04 +0000
Message-ID: <49708.c435654162@nixpkgs.nixlore.dev>
In-Reply-To: <49708@nixpkgs.nixlore.dev>
References: <49708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49708#issuecomment-435654162
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/sfyvn7gppa0hhw4w393isma2x9nibg6g-nix-index-0.1.2.drv'...
builder for '/nix/store/sfyvn7gppa0hhw4w393isma2x9nibg6g-nix-index-0.1.2.drv' failed with exit code 101; last 10 log li
nes:
      src/package.rs - package::StorePath::hash (line 214)
      src/package.rs - package::StorePath::name (line 198)
      src/package.rs - package::StorePath::origin (line 264)
      src/package.rs - package::StorePath::store_dir (line 232)
      src/util.rs - util::future_result (line 46)
      src/workset.rs - workset (line 16)

  test result: FAILED. 0 passed; 7 failed; 0 ignored; 0 measured; 0 filtered out

  error: test failed, to rerun pass '--doc'
```
