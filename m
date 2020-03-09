From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuCash cannot connect to German banks since 2019-09-14
Date: Mon, 09 Mar 2020 08:20:13 +0000
Message-ID: <68880.c596390238@nixpkgs.nixlore.dev>
In-Reply-To: <68880@nixpkgs.nixlore.dev>
References: <68880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68880#issuecomment-596390238
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With GnuCash in 20.03beta the problem still exists:

```
HBCI: 9050 - Die Nachricht enthält Fehler. (M)
HBCI: 9800 - Dialog abgebrochen (M)
HBCI: 3079 - Bitte wenden Sie sich an den Hersteller des Banking-Programms. (S)
HBCI: 9078 - Dialog abgebrochen - Banking-Programm ist nicht registriert. (S)
HBCI: 9010 - Der Auftrag wurde nicht ausgeführt. (S)
```
