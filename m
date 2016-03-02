From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice crashes when trying to open or save file
Date: Wed, 02 Mar 2016 21:02:34 +0000
Message-ID: <13452.c191428797@nixpkgs.nixlore.dev>
In-Reply-To: <13452@nixpkgs.nixlore.dev>
References: <13452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13452#issuecomment-191428797
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have only one LibreOffice output path, which means it is the same
version you originally reported the issue with (and Hydra build list
confirms that).

Fresh build of master LibreOffice (available on https://cache.nixos.org/
and the one I am using) is 
/nix/store/wn6q6axpr6frk9mwwvwnxg5m9zizcwgs-libreoffice-5.1.0.3 which 
does have a working open-file dialog.
