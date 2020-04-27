From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bluepy: init at 1.3.0
Date: Mon, 27 Apr 2020 01:45:17 +0000
Message-ID: <86064.c619664734@nixpkgs.nixlore.dev>
In-Reply-To: <86064@nixpkgs.nixlore.dev>
References: <86064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86064#issuecomment-619664734
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) and squash the commits.

This can be done with:
```
git reset HEAD~2
git add -- pkgs/
git commit --amend --no-edit
git push ... ... --force
```
