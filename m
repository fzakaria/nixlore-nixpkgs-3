From: "kazcw" <kazcw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser: install fails due to missing noscript xpi
Date: Fri, 05 Jul 2019 23:24:59 +0000
Message-ID: <64360.c508879095@nixpkgs.nixlore.dev>
In-Reply-To: <64360@nixpkgs.nixlore.dev>
References: <64360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64360#issuecomment-508879095
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, the mirror it's trying to fetch from doesn't seem to be available at all:
```
building '/nix/store/sy4741fk5am1cmqcs146c975j7fk15n9-noscript-5.1.2.xpi.drv'...
Switched to a new branch 'fetchgit'
Submodule 'translations' (https://git.torproject.org/translation.git) registered for path 'translations'
Initialized empty Git repository in /nix/store/yx3r1lf912n6xrgrnl7cx8gsllk2w51y-https-everywhere/translations/.git/

trying https://secure.informaction.com/download/releases/noscript-5.1.2.xpi
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (7) Failed to connect to secure.informaction.com port 443: Connection refused
error: cannot download noscript-5.1.2.xpi from any mirror
```
