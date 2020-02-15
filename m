From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libindicator: Fix indicator path
Date: Sat, 15 Feb 2020 20:54:43 +0000
Message-ID: <79832.c586640347@nixpkgs.nixlore.dev>
In-Reply-To: <79832@nixpkgs.nixlore.dev>
References: <79832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79832#issuecomment-586640347
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there are such packages, they would work before but not after this patch removed `${libdir}` from the .pc file.

indicator-application-gtk3 and mate-indicator-applet are working. Which may not work?
