From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qscintilla: revert bump to fix the build
Date: Wed, 02 May 2018 18:15:17 +0000
Message-ID: <39860.c386071581@nixpkgs.nixlore.dev>
In-Reply-To: <39860@nixpkgs.nixlore.dev>
References: <39860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39860#issuecomment-386071581
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review` seems fine:

```
Result in /tmp/nox-review-1iunr8nj
total 32
lrwxrwxrwx 1 ma27 users 52 May  2 20:08 result -> /nix/store/j9k3fxcplc7mh997l15dx6k4hwp45xdm-tora-3.1
lrwxrwxrwx 1 ma27 users 56 May  2 20:08 result-10 -> /nix/store/2rs6qyhmw8v315bqh18pk83pyb5zb3hk-octave-4.2.2
lrwxrwxrwx 1 ma27 users 60 May  2 20:08 result-11 -> /nix/store/nkq5ldzfdwzqn3nmj46m0xdj5kg9dyab-tortoisehg-4.5.2
lrwxrwxrwx 1 ma27 users 59 May  2 20:08 result-12 -> /nix/store/qd00krifrfpzkm3z6065c5h0w5shp9bk-sqliteman-1.2.0
lrwxrwxrwx 1 ma27 users 58 May  2 20:08 result-13 -> /nix/store/wk6221qsq1aqsw45d1npkm8prh4ki0p5-sonic-pi-3.0.1
lrwxrwxrwx 1 ma27 users 62 May  2 20:08 result-14 -> /nix/store/3p6rk7dw3sj5gdzclsp3jfyrxn2pqk34-openscad-2015.03-3
lrwxrwxrwx 1 ma27 users 64 May  2 20:08 result-2 -> /nix/store/zj3x270mdr203wgrs964z7arbwfvbwn5-octave-4.3.0pre23269
lrwxrwxrwx 1 ma27 users 56 May  2 20:08 result-3 -> /nix/store/0nl2gc98jl8cnpl659i61sa00c5mk2cw-octave-4.2.2
lrwxrwxrwx 1 ma27 users 64 May  2 20:08 result-4 -> /nix/store/bj07sqbx3vqy0scq8jrfh664q2qndmkn-qscintilla-qt4-2.9.4
lrwxrwxrwx 1 ma27 users 56 May  2 20:08 result-5 -> /nix/store/b93fqvyx6b7q2l8v2zz6mk9i3mzxyl9l-qgis-2.18.17
lrwxrwxrwx 1 ma27 users 70 May  2 20:08 result-6 -> /nix/store/hn5jzai45js2m5ypnaby6kwqqcancrrm-python2.7-qscintilla-2.9.4
lrwxrwxrwx 1 ma27 users 64 May  2 20:08 result-7 -> /nix/store/53d6x8465f976ci1l8hkgzspi12vzh2y-qscintilla-qt5-2.9.4
lrwxrwxrwx 1 ma27 users 64 May  2 20:08 result-8 -> /nix/store/a8i64jjjl7v7hrpzmpibqkvijzqcjz97-sqlitebrowser-3.10.1
lrwxrwxrwx 1 ma27 users 67 May  2 20:08 result-9 -> /nix/store/qsyxvyd6ms0xb5rfn7f4zp0gkvnwxwz7-minc-widgets-2016-04-20
```
