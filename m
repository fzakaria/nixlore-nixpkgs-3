From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: nix-shell with buildEnv is broken
Date: Fri, 27 Nov 2015 10:53:44 +0000
Message-ID: <11303.c160113133@nixpkgs.nixlore.dev>
In-Reply-To: <11303@nixpkgs.nixlore.dev>
References: <11303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11303#issuecomment-160113133
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant was, when I ran `nix-collect-garbage -d` while I still had the `nix-shell` open. Before the fix, dependencies of the environment were `gc-ed`, while now they aren't.

Anyhow, its works now :)
