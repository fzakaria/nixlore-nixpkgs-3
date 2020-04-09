From: "CloudArtAdmins" <CloudArtAdmins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 0.4.5 -> 0.5.10
Date: Thu, 09 Apr 2020 06:52:18 +0000
Message-ID: <84770.c611362212@nixpkgs.nixlore.dev>
In-Reply-To: <84770@nixpkgs.nixlore.dev>
References: <84770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84770#issuecomment-611362212
X-GitHub-Login: CloudArtAdmins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright... New error...
```
builder for '/nix/store/gcfkyy9nf40wkvpvybya4amgb2rlg18s-just-0.5.10.drv' failed with exit code 101; last 10 log lines:
  thread 'justfile::tests::run_shebang' panicked at 'Unexpected run error: Shebang { recipe: "a", command: "/usr/bin/env", argument: Some("sh"), io_error: Os { code: 2, kind: NotFound, message: "No such file or directory" } }', src/justfile.rs:309:3
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  
  
  failures:
      justfile::tests::run_shebang
  
  test result: FAILED. 359 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out
  
  error: test failed, to rerun pass '--lib'
cannot build derivation '/nix/store/vxay8cr5rqv3vv50jqsq5288gnzqdhgi-env.drv': 1 dependencies couldn't be built
```
Maybe add a WIP to the title of the pull request?
