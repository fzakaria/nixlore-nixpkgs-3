From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: adding application launchers
Date: Sun, 02 Dec 2018 07:26:40 +0000
Message-ID: <51363.c443487568@nixpkgs.nixlore.dev>
In-Reply-To: <51363@nixpkgs.nixlore.dev>
References: <51363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51363#issuecomment-443487568
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, executing `scilab-cli` gets this in the output
```
result/opt/scilab-6.0.1/bin/scilab-cli-bin: No such file or directory
```
So I guess the bash script `scilab` wants to run this binary, which is unpatched.

Possibly something to fix later.
