From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zotero can't open pdf/open links
Date: Mon, 28 Jan 2019 11:16:46 +0000
Message-ID: <48814.c458090573@nixpkgs.nixlore.dev>
In-Reply-To: <48814@nixpkgs.nixlore.dev>
References: <48814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48814#issuecomment-458090573
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get zotero to launch okular (both installed system-wide) without modifying either derivation and setting `QT_QPA_PLATFORM_PLUGIN_PATH=/run/current-system/sw/lib/qt-5.12/plugins`
