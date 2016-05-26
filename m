From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent cannot open library libQt5Widgets.so.5
Date: Thu, 26 May 2016 14:19:51 +0000
Message-ID: <15556.c221884476@nixpkgs.nixlore.dev>
In-Reply-To: <15556@nixpkgs.nixlore.dev>
References: <15556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15556#issuecomment-221884476
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar problem at least on qtox. bisected it down to @d22df66c54df371039f5d71382beddf559ec5f05 (removing fixQtModuleCMakeConfig) from @ttuegel
