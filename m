From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextdns: init at 1.7.0
Date: Thu, 02 Apr 2020 18:06:59 +0000
Message-ID: <84073.r386673778@nixpkgs.nixlore.dev>
In-Reply-To: <84073@nixpkgs.nixlore.dev>
References: <84073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84073#pullrequestreview-386673778
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) and squash the commits.

This can be done with:
```
git reset HEAD~1
git add -- pkgs/
git commit --amend --no-edit
git push ... ... --force
```
