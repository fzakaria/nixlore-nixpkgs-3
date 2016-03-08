From: "tomjridge" <tomjridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice spellcheck gb uk
Date: Tue, 08 Mar 2016 11:22:09 +0000
Message-ID: <13046.c193735888@nixpkgs.nixlore.dev>
In-Reply-To: <13046@nixpkgs.nixlore.dev>
References: <13046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13046#issuecomment-193735888
X-GitHub-Login: tomjridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 nix-env -qa '*' |grep myspell
myspell-dict-he-1.1
myspell-dict-he-1.1

I don't know hebrew :(

On ubuntu, installing libreoffice and myspell-en-gb and possibly libreoffice-l10n-uk worked.

Removing libreoffice and installing nix libreoffice, spell check also worked (presumably picking up myspell from ubuntu).

HTH
