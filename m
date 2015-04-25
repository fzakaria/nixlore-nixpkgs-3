From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.phpPackages.apc installation failed
Date: Sat, 25 Apr 2015 10:32:19 +0000
Message-ID: <7518.c96175177@nixpkgs.nixlore.dev>
In-Reply-To: <7518@nixpkgs.nixlore.dev>
References: <7518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7518#issuecomment-96175177
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems APC does not compile with php versions >5.5:
http://serverfault.com/questions/593888/pecl-apc-install-error-make-failed
