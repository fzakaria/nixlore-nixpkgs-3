From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: init at 1.0.0
Date: Tue, 13 Nov 2018 15:11:37 +0000
Message-ID: <50314.c438300685@nixpkgs.nixlore.dev>
In-Reply-To: <50314@nixpkgs.nixlore.dev>
References: <50314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50314#issuecomment-438300685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50314&attempt_id=5b9d2e1f-7e07-4d3c-be9f-a26d9e9cb4c3)

Attempted: wl-clipboard

Partial log (click to expand)
```
../src/wl-paste.c:226:5: warning: ignoring return value of 'pipe', declared with attribute warn_unused_result [-Wunused-result]
     pipe(pipefd);
     ^~~~~~~~~~~~
../src/wl-paste.c: In function 'primary_selection_device_selection':
../src/wl-paste.c:283:5: warning: ignoring return value of 'pipe', declared with attribute warn_unused_result [-Wunused-result]
     pipe(pipefd);
     ^~~~~~~~~~~~
ninja: build stopped: subcommand failed.
builder for '/nix/store/8hk2cvakjzkvqv562rb4q911rkk45gi9-wl-clipboard-1.0.0.drv' failed with exit code 1
error: build of '/nix/store/8hk2cvakjzkvqv562rb4q911rkk45gi9-wl-clipboard-1.0.0.drv' failed
```
