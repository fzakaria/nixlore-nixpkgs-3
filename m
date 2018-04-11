From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwsafe stopped working
Date: Wed, 11 Apr 2018 06:19:52 +0000
Message-ID: <38727.c380340227@nixpkgs.nixlore.dev>
In-Reply-To: <38727@nixpkgs.nixlore.dev>
References: <38727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38727#issuecomment-380340227
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I saw this:

```
[mark@nixos:~]$ pwsafe
pwsafe:[13296]: PWSprefs - using  config file: /home/mark//.pwsafe/pwsafe.cfg [R/W]
pwsafe:[13296]: Couldn't load default language catalog for Chinese
pwsafe:[13296]: Couldn't load default language catalog for Danish
pwsafe:[13296]: Couldn't load default language catalog for Dutch
pwsafe:[13296]: Couldn't load default language catalog for French
pwsafe:[13296]: Couldn't load default language catalog for German
pwsafe:[13296]: Couldn't load default language catalog for Italian
pwsafe:[13296]: Couldn't load default language catalog for Korean
pwsafe:[13296]: Couldn't load default language catalog for Polish
pwsafe:[13296]: Couldn't load default language catalog for Russian
pwsafe:[13296]: Couldn't load default language catalog for Spanish
pwsafe:[13296]: Couldn't load default language catalog for Swedish
pwsafe:[13296]: Selected language: menu id= 10245
free(): invalid pointer
Aborted
```

It looks like this is not deterministic.
