From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : QtQuick is not installed
Date: Tue, 05 Jan 2016 23:51:00 +0000
Message-ID: <12132.c169171893@nixpkgs.nixlore.dev>
In-Reply-To: <12132@nixpkgs.nixlore.dev>
References: <12132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12132#issuecomment-169171893
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is that sddm can be used with desktops other than KDE 5. I was hoping it was the case in NixOS.

Yes, absolutely: SDDM and KDE are independent. However, KDE provides a theme for SDDM and if you enable KDE 5 and SDDM simultaneously, this theme will be used by default. I wanted to rule this out as a source of the problem before I investigated myself.
