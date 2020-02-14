From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ifconfig-parser and jc: init
Date: Fri, 14 Feb 2020 19:26:10 +0000
Message-ID: <79452.c586438457@nixpkgs.nixlore.dev>
In-Reply-To: <79452@nixpkgs.nixlore.dev>
References: <79452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79452#issuecomment-586438457
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> commit history should be:
> 
> ```
> pythonPackages.ifconfig-parser: init at 0.0.5
> pythonPackages.jc: init at 1.7.2
> ```

Thanks!

I usually like to keep the history transparent but this is definitely cleaner.



> ```
> git reset HEAD~5
> git add  pkgs/development/python-modules/ifconfig-parser/
> git commit -m "pythonPackages.ifconfig-parser: init at 0.0.5"
> git add  pkgs/development/python-modules/jc/
> git commit -m "pythonPackages.jc: init at 1.7.2"
> git push .. .. --force
> ```
> 
> getting the changes to python-modules is a little more difficult, but you can use `git add -p` instead to selectively add certain changes to a given file

A rebase with rewords and fixups is easier IMO and avoids the second issue
