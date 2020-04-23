From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdagent: fixing 90s timeout on shutdown
Date: Thu, 23 Apr 2020 17:08:23 +0000
Message-ID: <85853.c618522903@nixpkgs.nixlore.dev>
In-Reply-To: <85853@nixpkgs.nixlore.dev>
References: <85853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85853#issuecomment-618522903
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please rebase your branch ontop of master, and force push to fix eval:
```
git pull -r origin/master
git push --force .. ..
```
