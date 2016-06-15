From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5.6 applications SIGSEGV at start
Date: Wed, 15 Jun 2016 19:45:05 +0000
Message-ID: <16255.c226298438@nixpkgs.nixlore.dev>
In-Reply-To: <16255@nixpkgs.nixlore.dev>
References: <16255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16255#issuecomment-226298438
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-store -qR /run/current-system/sw | grep qt or find  /run/current-system/sw/ -iname "*qt*" shows nothing. Do you mean something else by system path?
