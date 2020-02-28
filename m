From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] python37Packages.starlette: 0.13 -> 0.12.9
Date: Fri, 28 Feb 2020 07:25:26 +0000
Message-ID: <81055.c592385520@nixpkgs.nixlore.dev>
In-Reply-To: <81055@nixpkgs.nixlore.dev>
References: <81055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81055#issuecomment-592385520
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can always do this from a branch:
```
git checkout -b master-XXX
git rebase --onto master HEAD^
git push .. ..
```
to go from the 20.03 branch, to master
