From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwsafe stopped working
Date: Fri, 13 Apr 2018 15:17:44 +0000
Message-ID: <38727.c381168762@nixpkgs.nixlore.dev>
In-Reply-To: <38727@nixpkgs.nixlore.dev>
References: <38727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38727#issuecomment-381168762
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same here, still does not work.

```
[mark@nixos:~]$ env -i PATH=$PATH HOME=$HOME DISPLAY=$DISPLAY LANG=en_US.UTF-8 pwsafe
Couldn't load locale, falling back to default
Current locale doesn't support UTF-8
pwsafe:[1585]: PWSprefs - using  config file: /home/mark//.pwsafe/pwsafe.cfg [R/W]
pwsafe:[1585]: Couldn't load default language catalog for Chinese
pwsafe:[1585]: Couldn't load default language catalog for Danish
pwsafe:[1585]: Couldn't load default language catalog for Dutch
pwsafe:[1585]: Couldn't load default language catalog for French
pwsafe:[1585]: Couldn't load default language catalog for German
pwsafe:[1585]: Couldn't load default language catalog for Italian
pwsafe:[1585]: Couldn't load default language catalog for Korean
pwsafe:[1585]: Couldn't load default language catalog for Polish
pwsafe:[1585]: Couldn't load default language catalog for Russian
pwsafe:[1585]: Couldn't load default language catalog for Spanish
pwsafe:[1585]: Couldn't load default language catalog for Swedish
pwsafe:[1585]: Selected language: menu id= 10245
free(): invalid pointer
Aborted
```
