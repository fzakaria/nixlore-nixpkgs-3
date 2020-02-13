From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bayesian-optimization: init at 1.0.1
Date: Thu, 13 Feb 2020 17:01:03 +0000
Message-ID: <80017.c585861757@nixpkgs.nixlore.dev>
In-Reply-To: <80017@nixpkgs.nixlore.dev>
References: <80017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80017#issuecomment-585861757
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please squash commits, in accordance to CONTRIBUTING

```
git reset HEAD~3
git add pkgs/
git commit --amend --no-edit
git push .. .. --force
```
