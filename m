From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to easily upgrade NixOS from <=17.09 to 18.09
Date: Sat, 08 Sep 2018 19:28:33 +0000
Message-ID: <46387.c419667255@nixpkgs.nixlore.dev>
In-Reply-To: <46387@nixpkgs.nixlore.dev>
References: <46387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46387#issuecomment-419667255
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, the build-time closure of nix itself probably won't use placeholders yet, so the abortion itself would be the only blocker (as only new nix gets built and then it's used for further evaluation), but I can't see how to easily enforce this [...]
