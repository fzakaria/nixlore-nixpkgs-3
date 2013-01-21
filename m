From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python offlineDistutils and purity
Date: Mon, 21 Jan 2013 11:04:34 +0000
Message-ID: <271.c12493191@nixpkgs.nixlore.dev>
In-Reply-To: <271@nixpkgs.nixlore.dev>
References: <271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271#issuecomment-12493191
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This indeed happily downloads:

```
NIX_REMOTE= sudo nix-build -A ... 
```
