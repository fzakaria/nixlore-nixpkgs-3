From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubioath-desktop: prefix QML2_IMPORT_PATH
Date: Sun, 10 Mar 2019 11:59:37 +0000
Message-ID: <57122.c471281620@nixpkgs.nixlore.dev>
In-Reply-To: <57122@nixpkgs.nixlore.dev>
References: <57122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57122#issuecomment-471281620
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 no, that only happened when building separately via nix-build, and then calling from the nix store. Still, I often use that to try out applications.

Could you backport this to 19.03 and 18.09 too?
