From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No such file or directory for dependency
Date: Sun, 20 Nov 2016 01:37:48 +0000
Message-ID: <20555.c261752203@nixpkgs.nixlore.dev>
In-Reply-To: <20555@nixpkgs.nixlore.dev>
References: <20555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20555#issuecomment-261752203
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: This seems to be the magic command

```
nix-store --verify --check-contents --repair
```

It is still running (a LOT of stuff seems to be corrupt for me oO) but it is finding issues, so I am letting it run... If this fixes the problem, I will close the issue.
