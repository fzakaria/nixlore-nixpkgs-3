From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colormath: init at 3.0.0
Date: Sun, 05 Jan 2020 03:54:09 +0000
Message-ID: <76962.r338379674@nixpkgs.nixlore.dev>
In-Reply-To: <76962@nixpkgs.nixlore.dev>
References: <76962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76962#pullrequestreview-338379674
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, please squash the commits, there should only be one.
```
pythonPackages.colormath: init at 3.0.0
```
you could do:
```
git reset HEAD~5 # put last five commits into unstaged area
git add pkgs/
git commit -m "pythonPackages.colormath: init at 3.0.0"
git push <fork> <branch> --force
```
I would also like for you to add yourself as a maintainer :) https://github.com/NixOS/nixpkgs/pull/76640 is a good example of commit structure :). If you do, the commit history should be:
```
maintainers: add jonathanreeve
pythonPackages.colormath: init at 3.0.0
```
