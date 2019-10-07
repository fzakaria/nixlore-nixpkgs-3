From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Mon, 07 Oct 2019 09:55:58 +0000
Message-ID: <59372.c538927651@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372#issuecomment-538927651
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it looks like it four instances on my machine even if there's only one package:
```
Going to be running update for following packages:
 - gnome-builder-3.34.0

Press Enter key to continue...

Running update for:
Preparing worktree (new branch 'update-tmphlopysqe')
Updating files: 100% (19962/19962), done.
HEAD is now at 5610389e1ff fixup! gnome3.gdm: 3.34.0 → 3.34.1
Preparing worktree (new branch 'update-tmpbk29udcw')
HEAD is now at 5610389e1ff fixup! gnome3.gdm: 3.34.0 → 3.34.1
Preparing worktree (new branch 'update-tmpy36__ucd')
HEAD is now at 5610389e1ff fixup! gnome3.gdm: 3.34.0 → 3.34.1
Preparing worktree (new branch 'update-tmpip9rlkpa')
HEAD is now at 5610389e1ff fixup! gnome3.gdm: 3.34.0 → 3.34.1
 - gnome-builder-3.34.0: UPDATING ...

```
