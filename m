From: "rprechelt" <rprechelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc fails to build on OS X
Date: Fri, 22 Jul 2016 20:24:01 +0000
Message-ID: <16806.c234646877@nixpkgs.nixlore.dev>
In-Reply-To: <16806@nixpkgs.nixlore.dev>
References: <16806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16806#issuecomment-234646877
X-GitHub-Login: rprechelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a `nix-channel --update` today and then re-ran `nix-env -iA nixpkgs.gcc6`, and it got further in the installation process, but it finished with this error:

```
installing ‘gcc-wrapper-6.1.0’
building path(s) ‘/nix/store/mc7nx4j4y4ffyf1i97nn91skl5bak37l-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 87.
error creating link ‘/nix/store/mc7nx4j4y4ffyf1i97nn91skl5bak37l-user-environment/share’: File exists at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 87.
builder for ‘/nix/store/j9lw52i3km4f4ghrnlilnyzh2a5sxb8n-user-environment.drv’ failed with exit code 17
error: build of ‘/nix/store/j9lw52i3km4f4ghrnlilnyzh2a5sxb8n-user-environment.drv’ failed
```

Any ideas?
