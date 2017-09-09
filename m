From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_kobodeluxe_=E2=80=93_cannot_save_player_profile_and_savegam?= =?utf-8?q?es?=
Date: Sat, 09 Sep 2017 01:55:48 +0000
Message-ID: <29111.c328247262@nixpkgs.nixlore.dev>
In-Reply-To: <29111@nixpkgs.nixlore.dev>
References: <29111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29111#issuecomment-328247262
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try setting scores from the command line:

```
mkdir ~/.kobo-scores
kobodl -scores ~/.kobo-scores
```
