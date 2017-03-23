From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5ct: 0.24 -> 0.30
Date: Thu, 23 Mar 2017 18:51:23 +0000
Message-ID: <23333.c288824412@nixpkgs.nixlore.dev>
In-Reply-To: <23333@nixpkgs.nixlore.dev>
References: <23333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23333#issuecomment-288824412
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The README at [qt5ct](https://sourceforge.net/p/qt5ct/code/HEAD/tree/tags/qt5ct-0.30/) gives some hints on how to fix these issues:
- `export QT_QPA_PLATFORMTHEME=qt5ct`
- `qmake PLUGINDIR=<custom path>`

With the modified PR it works for me.

/cc @Ralith
