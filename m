From: "qrilka" <qrilka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell --pure: non-POSIX locales do not work (by default)
Date: Sat, 30 Mar 2019 21:28:51 +0000
Message-ID: <21820.c478290824@nixpkgs.nixlore.dev>
In-Reply-To: <21820@nixpkgs.nixlore.dev>
References: <21820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21820#issuecomment-478290824
X-GitHub-Login: qrilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumbled upon this seeing bad UTF-8 handling by `mc` installed with `home-manager`, fixed with setting `$LOCALE_ARCHIVE_2_11` like in https://gist.github.com/peti/2c818d6cb49b0b0f2fd7c300f8386bc3
