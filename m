From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.cadquery: init at 2.0RC0 & cq-editor: init at 0.1RC1
Date: Wed, 27 Nov 2019 17:55:24 +0000
Message-ID: <66254.c559192017@nixpkgs.nixlore.dev>
In-Reply-To: <66254@nixpkgs.nixlore.dev>
References: <66254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66254#issuecomment-559192017
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remember that small updates to a PR should be squashed into the commits which relate to the package, https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches

specifically:
```
If you have commits pkg-name: oh, forgot to insert whitespace: squash commits in this case. Use git rebase -i. 
```
