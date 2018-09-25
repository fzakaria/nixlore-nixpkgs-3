From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 10.8.0 -> 11.3.0, gitlab-ee: init at 11.3.0
Date: Tue, 25 Sep 2018 01:55:28 +0000
Message-ID: <45574.c424181454@nixpkgs.nixlore.dev>
In-Reply-To: <45574@nixpkgs.nixlore.dev>
References: <45574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45574#issuecomment-424181454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45574&attempt_id=42f6f4cb-112b-4a7d-8a89-530a1be3178e)

Attempted: gitlab, gitlab-workhorse, gitlab-shell, gitaly

Partial log (click to expand)
```
patching file lib/system_check/app/uploads_path_tmp_permission_check.rb
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
tar: Skipping to next header
tar: Skipping to next header
tar: Exiting with failure status due to previous errors
builder for '/nix/store/2768lgmqps0yzbvz0s29mlpghwps9pmw-gitlab-11.3.0.drv' failed with exit code 2
error: build of '/nix/store/2768lgmqps0yzbvz0s29mlpghwps9pmw-gitlab-11.3.0.drv' failed
```
