From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kbuild incompatible with "nix-shell -p qt5.full"
Date: Wed, 01 Mar 2017 17:57:27 +0000
Message-ID: <22945.c283417696@nixpkgs.nixlore.dev>
In-Reply-To: <22945@nixpkgs.nixlore.dev>
References: <22945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22945#issuecomment-283417696
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel: Thanks for the info. I needed that.

I've written this now (using sed in postFixup): https://github.com/bjornfor/nixpkgs/commit/a81cb9f1c08a1212d34c22ffb430becd54aff8f8

Do you want me to create a PR or just test it myself and apply to master + release-17.03?
