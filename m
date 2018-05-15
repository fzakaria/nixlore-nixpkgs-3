From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice starts with warnings
Date: Tue, 15 May 2018 08:29:01 +0000
Message-ID: <39831.c389086655@nixpkgs.nixlore.dev>
In-Reply-To: <39831@nixpkgs.nixlore.dev>
References: <39831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39831#issuecomment-389086655
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure whether you meant this, but: 
```
env -i PATH=$PATH LOCALE_ARCHIVE=$LOCALE_ARCHIVE DISPLAY=$DISPLAY HOME=$HOME LC_ALL=de_DE.UTF-8 perl -e 'print "1\n"'
1
```
