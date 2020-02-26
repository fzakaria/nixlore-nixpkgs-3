From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_14: init at 1.14 and switch to it
Date: Wed, 26 Feb 2020 09:55:57 +0000
Message-ID: <81071.c591339427@nixpkgs.nixlore.dev>
In-Reply-To: <81071@nixpkgs.nixlore.dev>
References: <81071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81071#issuecomment-591339427
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got this when applying the patch, which may or may not be relevant:
```
$ curl -sL https://github.com/NixOS/nixpkgs/pull/81071.patch | git am
Applying: go_1_14: init at 1.14 and switch to it
/home/rvolosatovs/src/github.com/NixOS/nixpkgs/.git/worktrees/nixos-unstable/rebase-apply/patch:275: space before tab in indent.
 		})
/home/rvolosatovs/src/github.com/NixOS/nixpkgs/.git/worktrees/nixos-unstable/rebase-apply/patch:276: space before tab in indent.
 	}
/home/rvolosatovs/src/github.com/NixOS/nixpkgs/.git/worktrees/nixos-unstable/rebase-apply/patch:277: trailing whitespace.
 
/home/rvolosatovs/src/github.com/NixOS/nixpkgs/.git/worktrees/nixos-unstable/rebase-apply/patch:301: space before tab in indent.
 	// sync tests
/home/rvolosatovs/src/github.com/NixOS/nixpkgs/.git/worktrees/nixos-unstable/rebase-apply/patch:302: space before tab in indent.
 	if goos != "js" { // js doesn't support -cpu=10
warning: squelched 13 whitespace errors
warning: 18 lines add whitespace errors.
```
