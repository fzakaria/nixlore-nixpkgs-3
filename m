From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: 0.8.7 -> 0.9.2
Date: Mon, 10 Jun 2019 10:44:51 +0000
Message-ID: <62922.c500373094@nixpkgs.nixlore.dev>
In-Reply-To: <62922@nixpkgs.nixlore.dev>
References: <62922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62922#issuecomment-500373094
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds but does't run.

```
[nix-shell:~/.cache/nix-review/pr-62922/results/nomad/bin]$ ./nomad 
./nomad: symbol lookup error: ./nomad: undefined symbol: nvmlDeviceGetGraphicsRunningProcesses
```
