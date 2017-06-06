From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zeal does not work
Date: Tue, 06 Jun 2017 16:49:58 +0000
Message-ID: <20368.c306548013@nixpkgs.nixlore.dev>
In-Reply-To: <20368@nixpkgs.nixlore.dev>
References: <20368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20368#issuecomment-306548013
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@olejorgenb Thanks for your tips :) I just did both setting `qt5ct.enable = true;` and the environment variable `QT_QPA_PLATFORMTHEME="qt5ct";` and it works :)
