From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-6.1.5.2 is broken (fails to open any files)
Date: Fri, 22 Mar 2019 13:48:29 +0000
Message-ID: <57957.c475627305@nixpkgs.nixlore.dev>
In-Reply-To: <57957@nixpkgs.nixlore.dev>
References: <57957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57957#issuecomment-475627305
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And with `en_US` instead of `en_GB`? I also wonder if setting `LOCALE_ARCHIVE` to point to Nixpkgs-provided `glibcLocales` (more precisely, `/lib/locale/locale-archive` inside that package) would help.
