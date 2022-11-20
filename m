From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QtWebKit needs to be deprecated
Date: Sun, 20 Nov 2022 18:35:26 +0000
Message-ID: <53079.c1321209502@nixpkgs.nixlore.dev>
In-Reply-To: <53079@nixpkgs.nixlore.dev>
References: <53079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53079#issuecomment-1321209502
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qgis depends on it and isn't in the main list.

Looks like it can build with QtWebEngine but won't work due to some bugs, see https://github.com/qgis/QGIS/commit/7c1d6165f127f682399f694d2a37377525eaba5d
