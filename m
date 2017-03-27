From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] FreeType 2.7.1 and Fontconfig defaults
Date: Mon, 27 Mar 2017 15:06:13 +0000
Message-ID: <23819.c289482418@nixpkgs.nixlore.dev>
In-Reply-To: <23819@nixpkgs.nixlore.dev>
References: <23819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23819#issuecomment-289482418
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe think of some generic mechanism to find out how the font is named now? So that we can recommend "use `fc-foo old-font`, search for `Name: new-font` there" or something.

EDIT: this doesn't seem possible without pulling the whole `fontconfig-ultimate` to the user's machine and conjuring a script to find and report differences. So maybe a generic warning is good enough...
