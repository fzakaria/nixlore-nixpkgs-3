From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django project error
Date: Sun, 29 Jun 2014 22:47:19 +0000
Message-ID: <3134.c47480734@nixpkgs.nixlore.dev>
In-Reply-To: <3134@nixpkgs.nixlore.dev>
References: <3134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3134#issuecomment-47480734
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run it without python :) just manage.py, in effect, that should be called
manage.sh.

On Mon, Jun 30, 2014 at 12:37 AM, Juan P. Daza P. notifications@github.com
wrote:

> Hi,
> 
> I installed python 2.7 and django 1.5 in my env and then enabled it; but
> when creating a django project with:
> 
> django-admin.py startproject myproj
> 
> And then using the manage.py script and error shows up:
> 
> django15:[ertech@sun:~/src/django15]$ python manage.py syncdb
> File "manage.py", line 2
> export
> PYTHONPATH=/nix/store/zifyk2dnph7a207dhmh4rdlw4x422alj-python2.7-Django-1.5.6/lib/python2.7/site-packages:/nix/store/bkvj4jmza28img8b688myq9b2la2q9ww-python-recursive-pth-loader-1.0/lib/python2.7/site-packages:/nix/store/ic4y16hjifcc7wdnd8hnpqbnwzy2vj9m-python2.7-setuptools-2.1/lib/python2.7/site-packages${PYTHONPATH:+:}$PYTHONPATH
> ^
> SyntaxError: invalid syntax
> 
> Looks like the python script have bash code.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/3134.

## 

www.debian.org - The Universal Operating System
