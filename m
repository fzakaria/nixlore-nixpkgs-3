From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdds: 1.2.2 -> 1.3.1
Date: Fri, 23 Mar 2018 14:05:44 +0000
Message-ID: <37675.c375675726@nixpkgs.nixlore.dev>
In-Reply-To: <37675@nixpkgs.nixlore.dev>
References: <37675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37675#issuecomment-375675726
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `libreoffice-still` is already broken, see https://hydra.nixos.org/build/71532582/nixlog/2

From what I can tell, `libreoffice-still` wants mdds 1.2 and currently uses the packaged version, while `libreoffice-fresh` wants mdds 1.3 and uses the bundled version.  It might be possible that both can use mdds 1.3, but it's hard to tell if they don't build ATM.
