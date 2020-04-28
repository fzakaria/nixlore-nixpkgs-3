From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: 2018.10.06 -> 2019.01.01
Date: Tue, 28 Apr 2020 22:34:43 +0000
Message-ID: <85576.c620890884@nixpkgs.nixlore.dev>
In-Reply-To: <85576@nixpkgs.nixlore.dev>
References: <85576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85576#issuecomment-620890884
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the proper way is something like (from command-line)

```bash
nix-prefetch-git
```
I usually just go the lazy way and copy the SHA256 that Nix puts on the command line though.
