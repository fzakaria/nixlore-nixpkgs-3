From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : QtQuick is not installed
Date: Wed, 13 Jan 2016 15:19:09 +0000
Message-ID: <12132.c171326425@nixpkgs.nixlore.dev>
In-Reply-To: <12132@nixpkgs.nixlore.dev>
References: <12132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12132#issuecomment-171326425
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heydojo Well, `systemd-logind` definitely needs to be started before `sddm`. Are you using @abbradar's latest patches for it from the `master` branch? It would also help to know if you are just logging in as a regular local user, or through a network account (LDAP, Kerberos, etc.).
