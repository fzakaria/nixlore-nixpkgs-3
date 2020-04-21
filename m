From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation.podman: Init module
Date: Tue, 21 Apr 2020 21:25:07 +0000
Message-ID: <85604.r397687394@nixpkgs.nixlore.dev>
In-Reply-To: <85604@nixpkgs.nixlore.dev>
References: <85604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85604#pullrequestreview-397687394
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks really good! The only issue I experienced was this message:
```
ERRO[0520] unable to close namespace: "close /proc/335/ns/user: bad file descriptor"
```
when exiting a container, seemingly at random. This might just be a podman bug and it doesn't seem to cause any problems.

Reviewed-by: talyz <talyz@users.noreply.github.com>
