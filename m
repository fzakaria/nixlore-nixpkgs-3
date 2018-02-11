From: "stubbfel" <stubbfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patch urls of calibre package are not found
Date: Sun, 11 Feb 2018 15:33:47 +0000
Message-ID: <34848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34848
X-GitHub-Login: stubbfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/5db4e631bdabe17c3b76f541f529ab348628c99b/pkgs/applications/misc/calibre/default.nix#L21-L23
 the url for  the disable_plugins.patch seems not exists any more:

>  wget http://bazaar.launchpad.net/~calibre-packagers/calibre/debian/download/head:/disable_plugins.py-20111220183043-dcl08ccfagjxt1dv-1/disable_plugins.py
> --2018-02-11 16:25:11--  http://bazaar.launchpad.net/~calibre-packagers/calibre/debian/download/head:/disable_plugins.py-20111220183043-dcl08ccfagjxt1dv-1/disable_plugins.py
> Auflösen des Hostnamens bazaar.launchpad.net (bazaar.launchpad.net)… 91.189.95.84
> Verbindungsaufbau zu bazaar.launchpad.net (bazaar.launchpad.net)|91.189.95.84|:80 … verbunden.
> HTTP-Anforderung gesendet, auf Antwort wird gewartet … 404 Not Found
> 2018-02-11 16:25:11 FEHLER 404: Not Found.

same result for no_updates_dialog.patch

https://github.com/NixOS/nixpkgs/blob/5db4e631bdabe17c3b76f541f529ab348628c99b/pkgs/applications/misc/calibre/default.nix#L26-L28

> wget http://bazaar.launchpad.net/~calibre-packagers/calibre/debian/download/head:/no_updates_dialog.pa-20081231120426-rzzufl0zo66t3mtc-16/no_updates_dialog.patch
> --2018-02-11 16:31:27--  http://bazaar.launchpad.net/~calibre-packagers/calibre/debian/download/head:/no_updates_dialog.pa-20081231120426-rzzufl0zo66t3mtc-16/no_updates_dialog.patch
> Auflösen des Hostnamens bazaar.launchpad.net (bazaar.launchpad.net)… 91.189.95.84
> Verbindungsaufbau zu bazaar.launchpad.net (bazaar.launchpad.net)|91.189.95.84|:80 … verbunden.
> HTTP-Anforderung gesendet, auf Antwort wird gewartet … 404 Not Found
> 2018-02-11 16:31:27 FEHLER 404: Not Found.

may is launch id  calibre-packagers is not available anymore

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34848
