From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Tue, 24 Jan 2017 22:44:52 +0000
Message-ID: <21495.c274963738@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-274963738
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR 
What I do have working right now:
1. full control over the package set by Nix -- intero/stack install zero packages
2. per-project nix sandbox
3. near-instant intero boots
4. intero finds all packages from the nix sandbox
