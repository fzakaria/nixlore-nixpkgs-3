From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator can't locate Qt libraries
Date: Fri, 22 Feb 2019 21:05:43 +0000
Message-ID: <23562.c466547615@nixpkgs.nixlore.dev>
In-Reply-To: <23562@nixpkgs.nixlore.dev>
References: <23562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23562#issuecomment-466547615
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All this information should be added in qtcreator's meta.longDescription imho.

For me even when removing the the configuration files it still finds an invalid qt5base which is in my path before qt5Full and refuses to add any projects. I usually grep the path for qt5full and add it manually in the `qt version` tab. But even then I'm only able to create qtWidget projects, QtQuick Projects still show "invalid kit" and complain about missing files on the command line.
