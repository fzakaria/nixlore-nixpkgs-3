From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] isso: module & init at 0.9.10 WIP
Date: Mon, 18 Jul 2016 20:00:16 +0000
Message-ID: <13587.c233440854@nixpkgs.nixlore.dev>
In-Reply-To: <13587@nixpkgs.nixlore.dev>
References: <13587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13587#issuecomment-233440854
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it shouldn’t be necessary imo.

have you tested it?

then resolve the merge conflicts and get it merged.

next step would be to use a WSGI Server like gunicorn for production use. the developer's choice is uWSGI but the debian package uses gunicorn. it is simpler to configure and has also a good performance. should be good most users.

https://posativ.org/isso/docs/extras/deployment/
https://github.com/jgraichen/debian-isso/blob/master/debian/isso.service
https://sicherheitskritisch.de/2015/04/sichere-installation-und-konfiguration-des-kommentarsystems-isso-auf-debian/
