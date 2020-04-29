From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: init at 1.7.8
Date: Wed, 29 Apr 2020 14:44:14 +0000
Message-ID: <85492.c621257638@nixpkgs.nixlore.dev>
In-Reply-To: <85492@nixpkgs.nixlore.dev>
References: <85492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85492#issuecomment-621257638
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry. If this is actually your first package, then a commit adding yourself as maintainer IS appropriate. Just make sure that it merges with ``master`` branch. I recommend rebasing, dropping the revert commit, and then ``git push -f`` that fixed branch. You should resolve whatever merge commit the maintainer list pops up.

Builds locally with ``nixpkgs-review pr 85492``
```
https://github.com/NixOS/nixpkgs/pull/85492
1 package built:
mailspring
```
