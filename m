From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simp_le: 0.6.1 -> 0.8.0
Date: Thu, 22 Mar 2018 13:40:20 +0000
Message-ID: <37493.c375309351@nixpkgs.nixlore.dev>
In-Reply-To: <37493@nixpkgs.nixlore.dev>
References: <37493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37493#issuecomment-375309351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37493&attempt_id=1dd3d805-4238-4e0c-abdf-5ea99cf47245)

Attempted: tests.acme

Partial log (click to expand)
```
error: command `curl https://example.com/ | grep -qF "hello world"' did not succeed (exit code 1)
command `curl https://example.com/ | grep -qF "hello world"' did not succeed (exit code 1)
cleaning up
killing webserver (pid 616)
killing letsencrypt (pid 593)
killing client (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/cxwb1wwyza4kvggsc7z8k0jaass8hlnn-vm-test-run-acme.drv' failed with exit code 255
error: build of '/nix/store/cxwb1wwyza4kvggsc7z8k0jaass8hlnn-vm-test-run-acme.drv' failed
```
