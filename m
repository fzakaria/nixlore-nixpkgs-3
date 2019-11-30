From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake builds can't find `pthread.h`
Date: Sat, 30 Nov 2019 01:21:49 +0000
Message-ID: <74303.c559902275@nixpkgs.nixlore.dev>
In-Reply-To: <74303@nixpkgs.nixlore.dev>
References: <74303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74303#issuecomment-559902275
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing i can think of is that you have an overlay affecting those packages.

```
[17:21:14] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix build -f . polybar intel-gmmlib && echo "Success"
Success
```
