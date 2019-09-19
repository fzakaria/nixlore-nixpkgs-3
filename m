From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qscintilla: 2.9.4 -> 2.11.2 and sqlitebrowser: 3.11.2
Date: Thu, 19 Sep 2019 19:21:25 +0000
Message-ID: <56034.c533272005@nixpkgs.nixlore.dev>
In-Reply-To: <56034@nixpkgs.nixlore.dev>
References: <56034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56034#issuecomment-533272005
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have another fix for qscintilla in  #68375 (did not see you did it already). My modifications are slightly different (I keep the `_qt?` suffix, just symling it to `libqscintilla2.so`). I guess both approaches are fine, but one needs to make it to master since the qscintilla update holds on other updates.
