From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5ct: 0.24 -> 0.30
Date: Wed, 01 Mar 2017 13:19:26 +0000
Message-ID: <23333.c283337417@nixpkgs.nixlore.dev>
In-Reply-To: <23333@nixpkgs.nixlore.dev>
References: <23333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23333#issuecomment-283337417
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it does not work on my NixOS system, though.

```
$ qt5ct &
Configuration path: /home/romildo/.config/qt5ct/
Shared QSS path: /nix/store/8zffs05x029qw4i8qxg9wjjqfc5rsqfb-qt5ct-0.30/share/qt5ct/qss/

$ ls -l /nix/store/8zffs05x029qw4i8qxg9wjjqfc5rsqfb-qt5ct-0.30/share/
total 4
dr-xr-xr-x 2 root root 4096 Dec 31  1969 applications

$ ls -l /nix/store/8zffs05x029qw4i8qxg9wjjqfc5rsqfb-qt5ct-0.30/lib/qt5/plugins/platformthemes/styles
total 36
-r-xr-xr-x 1 root root 34840 Dec 31  1969 libqt5ct-style.so
```
![qt5ct-error](https://cloud.githubusercontent.com/assets/1217934/23461211/cabab940-fe67-11e6-98db-f7812553b4e6.png)

I am not expert on Qt. Maybe someone knows how to deal with these issues and want to help.
