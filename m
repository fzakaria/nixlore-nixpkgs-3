From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MySQL 5.7.20 fails to install under macOS Sierra 10.12.6
Date: Sun, 15 Apr 2018 16:46:24 +0000
Message-ID: <36570.c381420449@nixpkgs.nixlore.dev>
In-Reply-To: <36570@nixpkgs.nixlore.dev>
References: <36570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36570#issuecomment-381420449
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe your channels are  out of date? Running this should work for you:

```
nix-env --install --prebuilt-only mysql-5.7.20 -f channel:nixpkgs-unstable
````
