From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubioath-desktop: prefix QML2_IMPORT_PATH
Date: Sun, 10 Mar 2019 22:43:24 +0000
Message-ID: <57122.c471361750@nixpkgs.nixlore.dev>
In-Reply-To: <57122@nixpkgs.nixlore.dev>
References: <57122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57122#issuecomment-471361750
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backported to 19.03 in 50876481a01.

18.09 is still on 3.1.0, which seems to be much older (more Python and less QT, not using pyotherside at all) - so it's not affected.
