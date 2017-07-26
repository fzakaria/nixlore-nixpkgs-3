From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] KDE PIM Applications
Date: Wed, 26 Jul 2017 08:28:46 +0000
Message-ID: <27224.c317985746@nixpkgs.nixlore.dev>
In-Reply-To: <27224@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224#issuecomment-317985746
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can get the GUI of kmail visible with this:
```
export QT_PLUGIN_PATH="/nix/store/4mr1rflvn9s25h9c6mykry7b422nxh0p-qtbase-5.9.0-bin/lib/qt-5.9/plugins"
kmail
```
which then gives this error:
```
The Email program encountered a fatal error and will terminate now. The error was: Unable to obtain agent type ''.
```
