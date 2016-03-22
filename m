From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lightdm does not "remember" user session
Date: Tue, 22 Mar 2016 15:25:02 +0000
Message-ID: <10349.c199863998@nixpkgs.nixlore.dev>
In-Reply-To: <10349@nixpkgs.nixlore.dev>
References: <10349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10349#issuecomment-199863998
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's how it looks like on my box:

# cd /var/lib/lightdm-data/ && ls -al

total 23
drwx------  5 lightdm lightdm  6 Mar 22 15:24 .
drwxr-xr-x 18 root    root    18 Dec 15 17:53 ..
drwxr-xr-x  4 lightdm lightdm  4 Mar 16 12:27 .cache
drwxrwx---  2 lightdm lightdm  2 Mar 16 12:27 lightdm
drwxrwx---  2 spinus  lightdm  2 Oct 29 09:23 spinus
-rw-------  1 lightdm lightdm 52 Mar 16 12:27 .Xauthority

2016-03-22 15:07 GMT+00:00 José Romildo Malaquias notifications@github.com
:

> Where would lightdm save user preferences? There is no file or directory
> with lightdm in its name on $HOME:
> 
> $ find $HOME -iname "_lightdm_" -or -iname "._lightdm_"
> 
> No file is found.
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/10349#issuecomment-199857381

## 

Tomasz Czyż
