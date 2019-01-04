From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `git-annex` has a wrong idea about `cp` on darwin
Date: Fri, 04 Jan 2019 22:37:59 +0000
Message-ID: <53423.c451589769@nixpkgs.nixlore.dev>
In-Reply-To: <53423@nixpkgs.nixlore.dev>
References: <53423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53423#issuecomment-451589769
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For searchability, a typical error would be:

```
$ git annex unannex filename
unannex filename cp: illegal option -- -
usage: cp [-R [-H | -L | -P]] [-fi | -n] [-apvXc] source_file target_file
       cp [-R [-H | -L | -P]] [-fi | -n] [-apvXc] source_file ... target_directory

git-annex: filename: getFileStatus: does not exist (No such file or directory)
failed
git-annex: unannex: 1 failed
```
