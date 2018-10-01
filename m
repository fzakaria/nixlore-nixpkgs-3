From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [18.09] flatpak: 0.99.3 -> 1.0.2 (cherry-picked from master)
Date: Mon, 01 Oct 2018 03:23:07 +0000
Message-ID: <47515.c425779968@nixpkgs.nixlore.dev>
In-Reply-To: <47515@nixpkgs.nixlore.dev>
References: <47515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47515#issuecomment-425779968
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first command finished with:
```
test script finished in 4931.26s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/qsp7pv9shizh84x7qs6hlhb95wn9msnf-vm-test-run-flatpak
```
The second finished with:
```
test script finished in 9.89s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/javwr6pb8mc1c1cw8y4zggrlx7ms61d8-vm-test-run-xdg-desktop-portal
```
I do not know if this means that tests were passed.
