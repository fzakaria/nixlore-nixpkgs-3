From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] feat: Add git-pages
Date: Sat, 02 Jan 2027 17:08:14 +0000
Message-ID: <610525.rc5123442847@nixpkgs.nixlore.dev>
In-Reply-To: <610525.rc5122788245@nixpkgs.nixlore.dev>
References: <610525@nixpkgs.nixlore.dev> <610525.rc5122788245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610525#discussion_r5123442847
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watson/package.nix b/pkgs/by-name/wa/watson/package.nix

No, it's not out of scope for this pr. It's actually mandatory. So remove 
```nix
dontCheckPythonMetadata = true;
```
and then skip all tests, not working. For every test, that isn't working, add a comment, why it's not working.
