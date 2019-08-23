From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: init at 0.0.1
Date: Fri, 23 Aug 2019 15:13:25 +0000
Message-ID: <65362.c524353402@nixpkgs.nixlore.dev>
In-Reply-To: <65362@nixpkgs.nixlore.dev>
References: <65362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65362#issuecomment-524353402
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What the heck is this commit set:

```ShellSession
~/P/nixpkgs ((3a0f023e…)|…)
$ git hub pull checkout 65362
Fetching pull/65362/head from git@github.com:NixOS/nixpkgs.git

~/P/nixpkgs ((6e99182f…)|…)
$ git rebase channels/nixos-unstable
First, rewinding head to replay your work on top of it...
Applying: calls: Initial commit to package the application
Applying: Corrected licence
Applying: Corrected licence
Using index info to reconstruct a base tree...
M	pkgs/applications/radio/calls/default.nix
Falling back to patching base and 3-way merge...
Auto-merging pkgs/applications/radio/calls/default.nix
No changes -- Patch already applied.

~/P/nixpkgs ((07e4206a…)|…)
$ nix-build -A calls
error: attribute 'calls' in selection path 'calls' not found
```
