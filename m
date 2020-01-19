From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: fix helper script paths
Date: Sun, 19 Jan 2020 01:45:22 +0000
Message-ID: <77993.r344971073@nixpkgs.nixlore.dev>
In-Reply-To: <77993@nixpkgs.nixlore.dev>
References: <77993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77993#pullrequestreview-344971073
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the contribution @ericnorris, everything looks good on my side :sparkles:.

Though I'd like to give some advice that's in our docs for later contributions.
It would be best to do
```
git checkout -b $branch_name
```
off the master branch instead of working directly on it.

Frequently, integrators my force push to branches to fixup work, and they could overwrite your master branch.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
