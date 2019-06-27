From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 0.8.7 -> 0.9.3
Date: Thu, 27 Jun 2019 19:04:47 +0000
Message-ID: <63854.c506472148@nixpkgs.nixlore.dev>
In-Reply-To: <63854@nixpkgs.nixlore.dev>
References: <63854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63854#issuecomment-506472148
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine on NixOS but when I try to run it, I get:
```
[nix-shell:~/.cache/nix-review/pr-63854]$ ./results/nomad/bin/nomad --version
./results/nomad/bin/nomad: symbol lookup error: ./results/nomad/bin/nomad: undefined symbol: nvmlDeviceGetGraphicsRunningProcesses
```
