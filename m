From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenet: rewrite wrapper to not depend on PATH
Date: Tue, 05 Jan 2016 00:58:09 +0000
Message-ID: <12107.c168858302@nixpkgs.nixlore.dev>
In-Reply-To: <12107@nixpkgs.nixlore.dev>
References: <12107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12107#issuecomment-168858302
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doublec I believe @spacekitteh was trying to run it under systemd, I assume as part of NixOS.

@spacekitteh I _think_, assuming you have Freenet as a systemd service somewhere in your config:

```
git clone --depth 1 https://github.com/VShell/nixpkgs.git
NIX_PATH=nixpkgs=`pwd`/nixpkgs nixos-rebuild switch
```

Should do it.
