From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i18n.defaultLocale is not respected in many programs
Date: Tue, 25 Sep 2018 07:55:17 +0000
Message-ID: <46569.c424243398@nixpkgs.nixlore.dev>
In-Reply-To: <46569@nixpkgs.nixlore.dev>
References: <46569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46569#issuecomment-424243398
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a build flag to build firefox with a locale: https://firefox-source-docs.mozilla.org/build/buildsystem/locales.html

I think it's just a matter of adding it to the configure flags: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/common.nix#L165

Although I don't know which path they refer to in the guide.
