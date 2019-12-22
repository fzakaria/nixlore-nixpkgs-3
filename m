From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bugwarrior: depend on jira, remove unused test deps
Date: Sun, 22 Dec 2019 20:11:53 +0000
Message-ID: <66234.r335668366@nixpkgs.nixlore.dev>
In-Reply-To: <66234@nixpkgs.nixlore.dev>
References: <66234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66234#pullrequestreview-335668366
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please squash the commits
```
git reset HEAD~5
git add pkgs/
git commit -m "pythonPackages.bugwarrior: depend on jira, comment out test deps"
git push <fork> <branch> --force
```
