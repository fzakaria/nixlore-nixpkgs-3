From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python35: 3.5.7 -> 3.5.8
Date: Tue, 29 Oct 2019 09:38:58 +0000
Message-ID: <72223.r308376726@nixpkgs.nixlore.dev>
In-Reply-To: <72223@nixpkgs.nixlore.dev>
References: <72223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72223#pullrequestreview-308376726
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Able to build `python35Packages.pytest python35Packages.requests`

```
[02:08:23] jon@jon-desktop /home/jon/projects/nixpkgs ((456f0997575...))
$ nix build -f . --keep-going python35Packages.pytest python35Packages.requests
[60 built, 16 copied (14.6 MiB), 7.6 MiB DL]
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
