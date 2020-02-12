From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ifconfig-parser and jc: init
Date: Wed, 12 Feb 2020 16:44:01 +0000
Message-ID: <79452.c585299079@nixpkgs.nixlore.dev>
In-Reply-To: <79452@nixpkgs.nixlore.dev>
References: <79452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79452#issuecomment-585299079
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
git reset HEAD~5
git add  pkgs/development/python-modules/ifconfig-parser/
git commit -m "pythonPackages.ifconfig-parser: init at 0.0.5"
git add  pkgs/development/python-modules/jc/
git commit -m "pythonPackages.jc: init at 1.7.2"
git push .. .. --force
```

getting the changes to python-modules is a little more difficult, but you can use `git add -p` instead to selectively add certain changes to a given file
