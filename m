From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.onnx: init at version 1.6.0
Date: Mon, 13 Jan 2020 20:44:53 +0000
Message-ID: <71211.c573861858@nixpkgs.nixlore.dev>
In-Reply-To: <71211@nixpkgs.nixlore.dev>
References: <71211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71211#issuecomment-573861858
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please squash the commits:
```
git reset HEAD^
git add pkgs/
git commit --amend --no-edit
git push <fork> <branch> --force
```
