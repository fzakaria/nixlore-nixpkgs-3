From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apt: 1.4.6 -> 1.8.4
Date: Tue, 01 Oct 2019 19:56:57 +0000
Message-ID: <69571.c537202774@nixpkgs.nixlore.dev>
In-Reply-To: <69571@nixpkgs.nixlore.dev>
References: <69571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69571#issuecomment-537202774
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at work I get 
```
[nix-shell:~/.cache/nix-review/pr-69571-2]$ ./results/apt/bin/apt --help
E: Unable to determine a suitable packaging system type
```
This may be from issues with a sandbox environment at my home computer, and not actually related to this PR :(
